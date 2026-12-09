#import "@preview/touying:0.7.4": *
#import "ssc-theme.typ": *

#set text(font: ("Source Sans 3"))
#set heading(numbering: "1.1")

#show raw.where(block: false): box.with(
  fill: luma(80.78%),
  inset: (x: 3pt, y: 0pt),
  outset: (y: 3pt),
  radius: 4pt,
)

#let code-fill = luma(80.78%)
#let output-fill = code-fill
#let output-accent = rgb("#3a9ebf")

#show raw.where(block: true): it => {
  if it.lang == "output" {
    block(
      fill: output-fill,
      stroke: (left: 3pt + output-accent),
      inset: 12pt,
      radius: 8pt,
      text(size: 9.5pt, it),
    )
  } else {
    block(
      fill: code-fill,
      inset: 12pt,
      radius: 8pt,
      text(size: 10.5pt, it),
    )
  }
}
#set raw(theme: auto)

#let logo(text, icon, baseline: 10%, hspace: 0.05em, height: 0.9em) = box[
  #text
  #h(hspace)
  #box(
    baseline: baseline,
    image(icon, height: height),
  )
]

#let cookiecutter-url = "https://github.com/ssciwr/cookiecutter-python-package"
#let nbstripout-url = "https://pypi.org/project/nbstripout/"
#let packaging-url = "https://ssciwr.github.io/python-packaging/"
#let peps-url = "https://peps.python.org/"
#let pep8-url = "https://peps.python.org/pep-0008/"
#let ruff-url = "https://docs.astral.sh/ruff/"
#let prerequisite-slides-url = "https://ssciwr.github.io/Python-best-practices-course/slides/ssciwr-pbp-course-prerequisites.pdf"
#let slides-url = "https://ssciwr.github.io/Python-best-practices-course/slides/ssciwr-pbp-course.pdf"
#let template-url = "https://github.com/ssciwr/python-project-template"
#let testing-url = "https://ssciwr.github.io/python-testing-intro/"
#let uv-url = "https://docs.astral.sh/uv/"


#show: institution-theme.with(
  title-logo: image("figures/ssc_iwr_uni_logos_darkmode.svg"),
  slide-logo: image("figures/ssc_logo_and_text.svg"),
  config-info(
    title: [Best Practices in #logo("", baseline: 40%, hspace: 0.2em, height: 1.5em, "figures/python-logo-generic.svg") Programming],
    author: [Thomas Isensee],
    date: datetime.today(),
    institution: [Scientific Software Center (SSC), Heidelberg University],
  ),
)

#title-slide(
  title-qr: grid(
    columns: (auto, auto),
    column-gutter: 1em,
    link(
      slides-url,
      stack(
        dir: ttb,
        spacing: .25em,
        align(
          center,
          image("figures/ssciwr-pbp-course-slides-qr.svg", width: 4cm),
        ),
        align(center, text(size: .55em)[Course slides]),
      ),
    ),
    link(
      prerequisite-slides-url,
      stack(
        dir: ttb,
        spacing: .25em,
        align(
          center,
          image("figures/ssciwr-pbp-prerequisite-slides-qr.svg", width: 4cm),
        ),
        align(center, text(size: .55em)[Prerequisite slides]),
      ),
    ),
  ),
)

== Outline <touying:hidden>

#components.adaptive-columns(outline(title: none, indent: 1em))


= Course Overview

#slide(title: "Course overview")[
  #grid(
    columns: (1fr, 1fr),
    rows: 2,
    column-gutter: 1em,
    row-gutter: (1em, 5em),
    grid.header([*Course focus*], [*What it's not*],),
    [
      #logo("Python", "figures/python-logo.svg") is widely used in science and research, from quick data analysis scripts to reusable packages and simulation workflows.

      This course focuses on practical habits and tools that make Python code easier to read, test, review, and share with collaborators.
    ],
    [
      This is not a full introduction to:

      - Git
      - type checking
      - testing
      - packaging

      We cover the minimum useful practices and point to dedicated #link("https://www.ssc.uni-heidelberg.de/en/learning/all-courses")[SSC courses].
    ]
  )
  #v(1cm)
  #grid(
    columns: (1fr, 1fr),
    rows: 2,
    column-gutter: 1em,
    row-gutter: (1em, 5em),
    grid.header([*Related SSC course material*], [],),
    [
  - Python testing: #link(testing-url)[Introduction to Python Testing]
  - Python packaging: #link(packaging-url)[Python Packaging]
  - Project template: #link(template-url)[SSC Python project template]
  - Project cookiecutter: #link(cookiecutter-url)[SSC Python package template]
    ],[]
  )
]


= Project Setup

== Python project

#slide(title: "Questions a project should answer")[
  Before talking about code style, a project should make clear:

  - Which Python environment should I use?
  - Where are dependencies recorded?
  - Is this a script or a package?
  - Where are tests expected to live?
  - Is the project under version control?
]

== Git
#slide(title: [#logo("Git", "figures/git-logo.svg") basics for this course])[

  Git is the history and collaboration layer for this development workflow.

  Most important aspects:

  - clone a repository with `git clone <repo-url>`
  - create or edit files
  - inspect changes with `git status` and `git diff`
  - commit changes with `git commit`
  - push committed changes to the remote repository with with `git push`
  - `.gitignore` for files that should not be committed

  For this course:
  - `gh student accept ssciwr-courses pbp-2026-12-10 <assignment-name>`
  - `gh student submit`

]

== Virtual environments

#slide(title: "Why isolated environments?")[
  An isolated environment keeps a project's dependencies separate from your system Python and from other projects.

  Benefits:

  - different projects can need different versions
  - installed tools do not leak between projects
  - collaborators can recreate the setup
  - CI and local development can use the same dependency list
]

#slide(title: "venv")[
  `venv` is part of Python and is a good default when you only need Python packages from PyPI.

  ```bash
  python -m venv .venv
  source .venv/bin/activate
  python -m pip install --upgrade pip
  python -m pip install ruff pytest mypy
  ```

  Add `.venv/` to `.gitignore`.
]

#slide(title: "Conda")[
  Conda is common in scientific Python, especially when a project depends on compiled libraries or non-Python packages.

  ```bash
  conda create -n my-project python=3.14.10
  conda activate my-project
  conda install numpy scipy
  python -m pip install ruff pytest
  ```
]

#slide(title: logo("uv", "figures/uv-logo-letter.svg"))[
  #link(uv-url)[uv] is a newer Python project and package manager written in Rust.

  It can:

  - create environments
  - install dependencies
  - run tools
  - manage lock files
  - support workspaces

  Highly recommended, not required for this course.
]

= PEPs, Style, Ruff, and pre-commit

#slide(title: "PEPs and PEP 8")[
  #grid(
    columns: (1fr, 1fr),
    row-gutter: 1em,
    grid.header([*PEP 8*], []),
    grid.cell(
      colspan: 2,
      [
        Python Enhancement Proposals (PEPs) describe Python language changes, processes, and conventions.

        - PEP index: #link(peps-url)[peps.python.org]
        - PEP 8: #link(pep8-url)[style guide for Python code]
      ],
    )
  )
  #v(1cm)
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    row-gutter: 1em,
    grid.header(grid.cell(colspan: 2)[*PEP 8 covers naming, indentation, imports, whitespace, comments, and layout conventions.*]),
    [
      For this course, the most important message is:

      - prefer consistency over personal taste
      - prefer readable code over clever code
      - automate formatting and linting whenever possible
      - adapt when a project already has a local style
    ],
    [
      - Use 4 spaces per indentation level.
      - Put imports at the top of the file.
      - Prefer one import per line.
      - Use `lowercase_with_underscores` for functions and variables.
      - Use `CamelCase` for classes.
      - Avoid ambiguous names such as `l`, `O`, and `I`.
      - Keep comments and code consistent.
      - #text(fill: red)[BORING!]
    ]
  )
]

#slide(title: "PEPs and PEP 8")[
  #grid(
    columns: (1fr, 1fr),
    row-gutter: 1em,
    grid.header([*PEP 8*], []),
    grid.cell(
      colspan: 2,
      [
        Python Enhancement Proposals (PEPs) describe Python language changes, processes, and conventions.

        - PEP index: #link(peps-url)[peps.python.org]
        - PEP 8: #link(pep8-url)[style guide for Python code]
      ],
    )
  )
  #v(1cm)
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    row-gutter: 1em,
    grid.header(grid.cell(colspan: 2)[*PEP 8 covers naming, indentation, imports, whitespace, comments, and layout conventions.*]),
    [
      For this course, the most important message is:

      - prefer consistency over personal taste
      - prefer readable code over clever code
      - automate formatting and linting whenever possible
      - adapt when a project already has a local style
      #v(1.5em)
      #align(center)[Easter Egg: Type #raw(block: false, lang: "python", "import this") and find enlightenment.]
    ],
    [
      - Use 4 spaces per indentation level.
      - Put imports at the top of the file.
      - Prefer one import per line.
      - Use `lowercase_with_underscores` for functions and variables.
      - Use `CamelCase` for classes.
      - Avoid ambiguous names such as `l`, `O`, and `I`.
      - Keep comments and code consistent.
      - #text(fill: red)[BORING!]
    ]
  )
]


#slide(title: "PEPs and PEP 8")[
  #align(center)[
    Easter Egg: Type #raw(block: false, lang: "python", "import this") and find enlightenment.

    ```output
    >>> import this
    The Zen of Python, by Tim Peters

    Beautiful is better than ugly.
    Explicit is better than implicit.
    Simple is better than complex.
    Complex is better than complicated.
    Flat is better than nested.
    Sparse is better than dense.
    Readability counts.
    Special cases aren't special enough to break the rules.
    Although practicality beats purity.
    Errors should never pass silently.
    Unless explicitly silenced.
    In the face of ambiguity, refuse the temptation to guess.
    There should be one-- and preferably only one --obvious way to do it.
    Although that way may not be obvious at first unless you're Dutch.
    Now is better than never.
    Although never is often better than *right* now.
    If the implementation is hard to explain, it's a bad idea.
    If the implementation is easy to explain, it may be a good idea.
    Namespaces are one honking great idea -- let's do more of those!
    ```
  ]
]

#slide(title: "Automated style feedback")[
  Manual style review is expensive and not very interesting (it's boring!).

  Let tools handle the boring parts so humans can review:

  - names
  - structure / architecture
  - tests
  - scientific correctness
  - performance
]

#slide(composer: (1fr, 1fr), title: [#logo("Ruff", "figures/ruff-logo.svg")])[
  #link(ruff-url)[Ruff] is a fast Python linter and formatter.

  In this course we use Ruff instead of teaching separate tools such as:

  - Flake8
  - isort
  - Black
  - pyupgrade
][
  #align(right)[
    #rect(
      fill: rgb("#261230"),
      figure(
        image("figures/ruff-gh-comparison.svg", width: 100%),
      )
    )
    #align(left)[It's very fast!]
  ]
]

#slide(title: "Install and run Ruff")[
  Install Ruff via #raw(block: false, lang: "bash", "python -m pip install ruff")
  #v(2em)
  #grid(
    columns: (1fr, 1fr),
    rows: 2,
    column-gutter: 1em,
    row-gutter: (1em, 5em),
    grid.header([*Linting*], [*Formatting*],),
    [
      Linters focus on code health and bug detection.
      ```bash
      ruff check path/to/code.py
      ruff check path/to/package/
      ```
      or
      ```bash
      # Apply safe automatic lint fixes
      ruff check --fix .
      ```
      or check #logo("Jupyter", "figures/jupyter-logo.svg") notebooks
      ```bash
      ruff check analysis.ipynb
      ```
    ],
    [
      Formatters focus on visual style and rewrite text layout.
      ```bash
      ruff format path/to/code.py
      ruff format path/to/package/
      ```
      or
      ```bash
      # Check formatting without changing files
      ruff format --check .
      ```
    ]
  )
]

#slide(title: "Reading Ruff messages")[
  Ruff reports the rule, location, code context, and often a fix.
  ```bash
F401 [*] `os` imported but unused
 --> sensor_report.py:6:8
  |
4 | import statistics
5 | from pathlib import Path
6 | import os
  |        ^^
7 |
8 | DATA_FILE=Path(__file__).parent / "data" / "readings.csv"
  |
help: Remove unused import: `os`
  |
5 | from pathlib import Path
  - import os
  ```

  - `F401` is the rule code.
  - `sensor_report.py:6:8` is file, line, and column.
  - `[*]` means Ruff can fix this automatically.
  - the `help` line explains the change.
]

#slide(title: "Configuring Ruff")[
  #grid(
    columns: (1fr, 1fr),
    rows: 2,
    column-gutter: 1em,
    row-gutter: (1em, 5em),
    grid.header([*#raw(block: false, "pyproject.toml"):*], [*#raw(block: false, "ruff.toml")*],),
    [
      ```toml
      [tool.ruff]
      line-length = 79

      [tool.ruff.lint]
      select = [
          "E",  # pycodestyle errors
          "F",  # Pyflakes
          "B",  # flake8-bugbear
          "I",  # import sorting
          "UP", # pyupgrade
          "SIM",
      ]
      ```
    ],
    [
      ```toml
      line-length = 79

      [lint]
      select = ["E", "F", "B", "I", "UP", "SIM"]
      ```
    ]
  )
  #v(1cm)
  #align(center)[Start with a small rule set and add more rules deliberately.]
]

#slide(title: [#logo("pre-commit", "figures/pre-commit-logo.svg") and Ruff])[
  `pre-commit` runs checks before a commit is created.
  #v(2em)
  #grid(
    columns: (1fr, 1fr),
    rows: 2,
    column-gutter: 1em,
    row-gutter: (1em, 5em),
    grid.header([*Install/Setup*], [*Configuration*],),
    [
      This helps when a project starts clean, then collaborators join and not everyone uses the same editor setup.

      ```bash
      python -m pip install pre-commit
      pre-commit install
      ```
    ],
    [
      `.pre-commit-config.yaml` in repository root:
      ```yaml
      repos:
        - repo: https://github.com/astral-sh/ruff-pre-commit
          rev: v0.17.6
          hooks:
            - id: ruff-check
              args: [--fix, --show-fixes]
            - id: ruff-format
      ```

      Run all hooks manually with #raw(block: false, lang: "bash", "pre-commit run --all-files").
    ]
  )
]

#slide(title: [#logo("pre-commit", "figures/pre-commit-logo.svg") and other tools])[
  `pre-commit` can apply other useful tools as well.

  #grid(
    columns: (1.2fr, 1fr),
    rows: 2,
    column-gutter: 0.5em,
    row-gutter: 1em,
    grid.header([*General*], [*nbstripout*],),
    [
      ```yaml
      repos:
        - repo: https://github.com/pre-commit/pre-commit-hooks
          rev: v6.0.0
          hooks:
            - id: end-of-file-fixer
            - id: check-added-large-files
            - id: check-json
            - id: check-toml
            - id: check-yaml
            - id: mixed-line-ending
            - id: requirements-txt-fixer
            - id: trailing-whitespace
      ```
      Always good to have.
    ],
    [
      ```yaml
      repos:
        - repo: https://github.com/kynan/nbstripout
          rev: 0.9.2
          hooks:
            - id: nbstripout
              files: ".ipynb"
      ```
      Remove output from Jupyter notebooks. Commit only code.
    ]
  )
]

#slide(title: "pre-commit and GitHub")[
  Services such as #link("https://pre-commit.ci/")[`pre-commit.ci`] can run the same hooks on pull requests and
  even commit automatic fixes.

  #align(left)[
    #figure(
      image("figures/pre-commit-bot-gh.png", width: 100%),
    )
  ]
  #v(2em)
  #align(center)[Your colleagues won't be able to mess up your code!]
]

#slide(title: [Exercise 1: ruff and pre-commit])[
  #align(center + horizon)[
    #set text(size: 1.5em)
    #raw(block: false, lang: "bash", "gh student accept ssciwr-courses pbp-2026-12-10 ruff")
  ]
]

#slide(title: [Exercise 1: #raw(block: false, lang: "bash", "gh student accept ssciwr-courses pbp-2026-12-10 ruff")])[
  #grid(
    columns: (1fr, 1fr),
    rows: 2,
    gutter: 1em,
    grid.cell(rowspan: 2)[
      1. Install Ruff and pre-commit via #raw(block: false, lang: "bash", "python -m pip install ruff pre-commit")
      2. Run #raw(block: false, lang: "bash", "ruff check .") and inspect the output.
      3. Run #raw(block: false, lang: "bash", "ruff check --fix .") and inspect the diff via #raw(block: false, lang: "bash", "git diff").
      4. Run #raw(block: false, lang: "bash", "ruff format .") and inspect the diff via #raw(block: false, lang: "bash", "git diff").
      5. Add a pre-commit configuration file `.pre-commit-config.yaml`.
    ],
    [
      `.pre-commit-config.yaml` in repository root:
      ```yaml
      repos:
        - repo: https://github.com/astral-sh/ruff-pre-commit
          rev: v0.17.6
          hooks:
            - id: ruff-check
              args: [--fix, --show-fixes]
            - id: ruff-format
      ```

      6. Run #raw(block: false, lang: "bash", "pre-commit install").
      7. #raw(block: false, lang: "bash", "git add <changed-files>").
      8. Commit changes via #raw(block: false, lang: "bash", "git commit -m \"Fix format\"")
      9. Run #raw(block: false, lang: "bash", "gh student submit") for submitting.
  ]
  )
]


= Python packaging

#slide(title: "Script or package?")[
  Not every file needs to become a package. A script with a small test function can stay a script, or a notebook.

  Consider a package when code is:

  - imported from multiple scripts or notebooks
  - reused by collaborators
  - tested in CI
  - documented as an importable API
  - installed into an environment
  - published or archived as a reusable tool
]

#slide(title: "Minimal package-shaped project")[
  #grid(
    columns: (1fr, 1fr),
    gutter: 1em,
    grid.header([*Project structure*], [],),
    [
      ```text
      my-project/
      ├── README.md
      ├── pyproject.toml
      ├── src/
      |   └── my_project/
      |       ├── __init__.py
      |       └── analysis.py
      └── tests/
          └── test_analysis.py
      ```

      `src/` helps tests use the installed package.

      `tests/` keeps tests separate from library code.

      `README.md` contains general information about the repository and is displayed as front page on GitHub and others.
    ],
    []
  )
]

#slide(title: "Minimal package-shaped project")[
  #grid(
    columns: (1fr, 1fr),
    gutter: 1em,
    grid.header([*Project structure*], [*Project metadata*],),
    [
      ```text
      my-project/
      ├── README.md
      ├── pyproject.toml
      ├── src/
      |   └── my_project/
      |       ├── __init__.py
      |       └── analysis.py
      └── tests/
          └── test_analysis.py
      ```

      `src/` helps tests use the installed package.

      `tests/` keeps tests separate from library code.

      `README.md` contains general information about the repository and is displayed as front page on GitHub and others.
    ],
    [
      `pyproject.toml` started as build-system configuration, but today it is also the standard place for project metadata and tool configuration.

      It can record:

      - project metadata (Version, description, authors etc.)
      - supported Python versions
      - dependencies
      - optional development dependencies
      - build-backend and tool settings for Hatchling, Ruff, pytest, mypy, and others
    ]
  )
]

#slide(title: "pyproject.toml")[
  #grid(
    columns: (1fr, 1fr),
    gutter: 1em,
    grid.header([*File content*], [*Project metadata*],),
    [
      ```toml
      [build-system]
      requires = ["hatchling"]
      build-backend = "hatchling.build"

      [project]
      name = "my-analysis"
      version = "0.1.0"
      requires-python = ">=3.11"
      dependencies = ["numpy", "pandas"]

      [project.optional-dependencies]
      dev = ["pytest", "ruff", "mypy"]
      ```

      The key idea: another person or CI should be able to recreate the setup without any effort.
    ],
    [
      `pyproject.toml` started as build-system configuration, but today it is also the standard place for project metadata and tool configuration.

      It can record:

      - project metadata (Version, description, authors etc.)
      - supported Python versions
      - dependencies
      - optional development dependencies
      - build-backend and tool settings for Hatchling, Ruff, pytest, mypy, and others
    ]
  )
]

#slide(title: "Tool configuration example")[
  #grid(
    columns: (1fr, 1fr),
    gutter: 1em,
    grid.header([*File content*], [*Project metadata*],),
    [
      ```toml
      [build-system]
      requires = ["hatchling"]
      build-backend = "hatchling.build"

      [project]
      name = "my-analysis"
      version = "0.1.0"
      requires-python = ">=3.11"
      dependencies = ["numpy", "pandas"]

      [project.optional-dependencies]
      dev = ["pytest", "ruff", "mypy"]
      ```

      The key idea: another person or CI should be able to recreate the setup without any effort.
      #grid(
        columns: (1fr, 1fr),
        gutter: 1em,
        [
          ```toml
          [tool.ruff]
          line-length = 79
          ```
        ],
        [
          ```toml
          [tool.pytest.ini_options]
          testpaths = ["tests"]
          ```
        ]
      )
    ],
    [
      `pyproject.toml` started as build-system configuration, but today it is also the standard place for project metadata and tool configuration.

      It can record:

      - project metadata (Version, description, authors etc.)
      - supported Python versions
      - dependencies
      - optional development dependencies
      - build-backend and tool settings for Hatchling, Ruff, pytest, mypy, and others
    ]
  )
]

#slide(title: [Exercise 2: Python packaging])[
  #align(center + horizon)[
    #set text(size: 1.5em)
    #raw(block: false, lang: "bash", "gh student accept ssciwr-courses pbp-2026-12-10 packaging")
  ]
]

#slide(title: [Exercise 2: #raw(block: false, lang: "bash", "gh student accept ssciwr-courses pbp-2026-12-10 packaging")])[
  #grid(
    columns: (1fr, 1fr),
    gutter: 1em,
    [
      1. Install pytest via #raw(block: false, lang: "bash", "python -m pip install -r requirements-dev.txt").
      2. Run #raw(block: false, lang: "bash", "python example.py") and #raw(block: false, lang: "bash", "python -m pytest").
      3. Create #raw(block: false, "src/measurement_tools/") and move #raw(block: false, "measurement_tools.py") to #raw(block: false, "analysis.py") there.
    ],
    [
      4. Add #raw(block: false, "__init__.py") and the minimal #raw(block: false, "pyproject.toml") shown in the README.
      5. Install via #raw(block: false, lang: "bash", "python -m pip install -e .").
      6. Run the example and tests again.
      7. Commit and submit via #raw(block: false, lang: "bash", "gh student submit").
    ]
  )
  #v(1cm)
  #grid(
    columns: (1fr, 1.5fr),
    gutter: 1em,
    [
      ```text
      measurement-tools/
      ├── .gitignore
      ├── LICENSE.md
      ├── pyproject.toml
      ├── README.md
      ├── src/
      |   └── measurement_tools/
      |       ├── __init__.py
      |       └── analysis.py
      └── tests/
          └── test_measurement_tools.py
      ```
    ],
    [
      `__init__.py`:
      ```python
      from .analysis import center_measurements, mean_measurement

      __all__ = ["center_measurements", "mean_measurement"]
      ```
    ]
  )

]

#slide(title: link("https://github.com/ssciwr/cookiecutter-python-package")[SSC Python package cookiecutter])[
  #grid(
    columns: (1fr, 1fr),
    gutter: 1em,
    row-gutter: 1em,
    grid.header([*Run cookiecutter, answer questions*], [*Insepect new package*],),
    [
      ```bash
    $ cookiecutter cookiecutter-python-package/
      [1/10] project_name (My Project): my-project
      [2/10] remote_url (None):
      [3/10] project_slug (my-project):
      [4/10] full_name (Your Name): My Name
      [5/10] Select license
        1 - MIT
        2 - BSD-2
        3 - GPL-3.0
        4 - LGPL-3.0
        5 - None
        Choose from [1/2/3/4/5] (1):
      [6/10] Select github_actions_ci
        1 - Yes
        2 - No
        Choose from [1/2] (1):
        .
        .
      ```
    ],
    [
      #grid(
        columns: (1fr, 1fr),
        gutter: 1em,
        [
          ```text
          ├── CITATION.cff
          ├── codecov.yml
          ├── COPYING.md
          ├── doc/
          ├── FILESTRUCTURE.md
          ├── LICENSE.md
          ├── notebooks
          │   └── demo.ipynb
          ├── pyproject.toml
          ├── README.md
          ├── src
          │   └── my_project
          │       └── __init__.py
          ├── tests
          │   ├── conftest.py
          │   ├── __init__.py
          │   └── test_my_project.py
          └── TODO.md
          ```
        ],
        [
          Follow instructions in `TODO.md` to finish the setup of your new package.
        ]
      )
    ]
  )
]

= Tests and Type Hints

#slide(title: "Why tests are essential?")[
  #grid(
    columns: (1fr, 1fr),
    gutter: 1em,
    grid.header([*Tests are executable assumptions*], [*Tests in scientific code*],),
    [
      Tests are executable assumptions. They help answer:

      - Does the code do what I think it does?
      - Did my recent change break old behavior?
      - Can a collaborator change this without guessing?
      - Does the code still work on a clean machine or in CI?
    ],
    [
      - For scientific code, tests are not only software engineering hygiene.
      - They are part of making computational results trustworthy.
      - This course only gives a short introduction.
    ]
  )
  #v(2cm)
  #align(center)[Full course: #link(testing-url)[Introduction to Python Testing]]
]

#slide(title: "A tiny pytest example")[
  #grid(
    columns: (3fr, 2fr),
    gutter: 1em,
    grid.header([*Code under test*], [*A pytest example*],),
    [
      ```python
      def mean(values):
          return sum(values) / len(values)
      ```
      #v(4em)
      ```bash
      python -m pytest
      ```

      The pattern:

      - put expected behavior in code
      - cover normal cases and edge cases
      - run tests before and after refactoring
      - ideally run tests in GitHub CI (or other) upon any pull request
    ],
    [
      ```python
      import pytest

      from statistics_tools import mean

      def test_mean_of_three_values():
          assert mean([1.0, 2.0, 3.0]) == 2.0

      def test_mean_of_empty_list_raises():
          with pytest.raises(ZeroDivisionError):
              mean([])
      ```
    ]
  )
]

#slide(title: "Type hints")[
  Type hints describe what kind of values code expects and returns:

  ```python
  def total(values: list[float]) -> float:
      return sum(values)
  ```

  Python does not normally enforce these annotations at runtime. Their main value is that they help readers, editors, and type-checking tools.
]

#slide(title: [Type hints: `None` and defaults])[
  A type annotation and a default answer different questions:

  #grid(
    columns: (1fr, 1fr),
    gutter: 1em,
    grid.header([*Which values are allowed?*], [*May the argument be omitted?*]),
    [
      ```python
      def report(label: str | None): ...
      ```

      The caller must provide `label`, but its value may be a string or `None`:
      `report(None)` is valid; `report()` is not.
    ],
    [
      ```python
      def report(label: str = "Results"): ...
      ```

      The caller may omit `label`. Its default is `"Results"`, and its declared type does not include `None`.
    ],
  )

  #align(center)[
    Both ideas can be combined:

    ```python
    def report(
        values: list[float],
        label: str | None = None,
        precision: int = 2,
    ) -> str:
        ...
    ```

    `label` may be omitted or set to `None`; `precision` may be omitted but should be an `int` when supplied.
  ]
]

#slide(title: logo("", "figures/mypy_light.svg"))[
  #grid(
    columns: (2fr, 3fr),
    gutter: 1em,
    grid.header([*Installation/Setup*], [*example.py*],),
    [
      Install mypy:

      ```bash
      python -m pip install mypy
      ```

      Run it:

      ```bash
      mypy path/to/code.py
      ```
    ],
    [
      ```python
      def total(values: list[float]) -> float:
          return sum(values)

      measurements = ["1.0", "2.0", "3.0"]
      print(total(measurements))
      ```
      ```bash
      14:00 $ mypy example.py
      example.py:5: error: Argument 1 to "total" has incompatible type "list[str]"; expected "list[float]"  [arg-type]
      Found 1 error in 1 file (checked 1 source file)
      ```

      At runtime this fails. A type checker can flag the mistake earlier:\
      `list[str]` is not `list[float]`.
    ]
  )
]

#slide(title: [Exercise 3: Python testing])[
  #align(center + horizon)[
    #set text(size: 1.5em)
    #raw(block: false, lang: "bash", "gh student accept ssciwr-courses pbp-2026-12-10 tests")
  ]
]

#slide(title: [Exercise 3: #raw(block: false, lang: "bash", "gh student accept ssciwr-courses pbp-2026-12-10 tests")])[
  #grid(
    columns: (1fr, 1fr),
    gutter: 1em,
    [
      1. Install mypy via #raw(block: false, lang: "bash", "python -m pip install mypy").
      2. Run #raw(block: false, lang: "bash", "python -m sample_summary") and #raw(block: false, lang: "bash", "python -m pytest").
    ],
    [
      3. Now run #raw(block: false, lang: "bash", "python -m mypy sample_summary.py").
      4. Examine the issues and fix them.
    ]
  )
  #v(2cm)
  #align(center)[
    ```bash
      sample_summary.py:18: error: List comprehension has incompatible type List[str]; expected List[float]  [misc]
      sample_summary.py:31: error: Function is missing a type annotation  [no-untyped-def]
      sample_summary.py:41: error: Call to untyped function "render_summary" in typed context  [no-untyped-call]
      Found 3 errors in 1 file (checked 2 source files)
    ```
  ]
]

#slide(title: [Exercise 3: #raw(block: false, lang: "bash", "gh student accept ssciwr-courses pbp-2026-12-10 tests")])[
  #grid(
    columns: (1fr, 1fr),
    gutter: 1em,
    [
      1. Install mypy via #raw(block: false, lang: "bash", "python -m pip install mypy").
      2. Run #raw(block: false, lang: "bash", "python -m sample_summary.py") and #raw(block: false, lang: "bash", "python -m pytest").
    ],
    [
      3. Now run #raw(block: false, lang: "bash", "python -m mypy sample_summary.py").
      4. Examine the issues and fix them.
    ]
  )
  ```python
    return [float(row[1]) for row in rows]
  ```
  ```python
    def render_summary(total: float, accepted: bool) -> str:
  ```

  5. Extend `tests/test_sample_summary.py` with a test `test_tolerance_boundary_is_included` expressing this requirement:
  ```text
  A measured value exactly one tolerance away from its target is accepted. For example, `9.5` is within a tolerance of `0.5` around `10.0`.
  ```
]

#slide(title: [Exercise 3: #raw(block: false, lang: "bash", "gh student accept ssciwr-courses pbp-2026-12-10 tests")])[
  #grid(
    columns: (1fr, 1fr),
    gutter: 1em,
    [
      1. Install mypy via #raw(block: false, lang: "bash", "python -m pip install mypy").
      2. Run #raw(block: false, lang: "bash", "python -m sample_summary.py") and #raw(block: false, lang: "bash", "python -m pytest").
    ],
    [
      3. Now run #raw(block: false, lang: "bash", "python -m mypy sample_summary.py").
      4. Examine the issues and fix them.
    ]
  )
  ```python
    return [float(row[1]) for row in rows]
  ```
  ```python
    def render_summary(total: float, accepted: bool) -> str:
  ```

  5. Extend `tests/test_sample_summary.py` with a test `test_tolerance_boundary_is_included` expressing this requirement:
  ```text
  A measured value exactly one tolerance away from its target is accepted. For example, `9.5` is within a tolerance of `0.5` around `10.0`.
  ```
  #grid(
    columns: (3fr, 2fr),
    gutter: 1em,
    [
      ```python
      def test_tolerance_boundary_is_included() -> None:
          assert is_within_tolerance(9.5, target=10.0, tolerance=0.5)
      ```
    ],
    [
      6. Run #raw(block: false, lang: "bash", "python -m pytest") again.
      7. Run #raw(block: false, lang: "bash", "gh student submit") for submitting.
    ]
  )
]


= Common Python Pitfalls

#slide(title: "Names refer to objects")[
  Assigning a list to another name does not copy it:

  ```python
  original = [[1, 2], [3, 4]]
  alias = original
  alias[0].append(99)
  print(original)  # [[1, 2, 99], [3, 4]]
  ```

  Both names refer to the same object. A mutation through either name is visible through the other.
]

#slide(title: "Copy nested data deliberately")[
  A shallow copy creates a new outer list, but nested objects are still shared:

  ```python
  copied = original.copy()
  copied[0].append(99)
  print(original)  # [[1, 2, 99], [3, 4]]
  ```

  When nested values must be independent, copy the known structure explicitly or use `deepcopy` deliberately:

  ```python
  from copy import deepcopy

  copied = deepcopy(original)
  ```

  `deepcopy` may copy more than intended. Copy only when independent state is actually required.
]

#slide(title: "Mutable default arguments")[
  Defaults are evaluated once, so this list is shared between calls:
  #grid(
    columns: (3fr, 1fr),
    rows: 2,
    column-gutter: 1em,
    row-gutter: (1em, 5em),
    [
      ```python
      def add_sample(value: float, samples: list[float] = []) -> list[float]:
          samples.append(value)
          return samples
      ```
      Test this by calling the function twice.
    ],
    [
      ```output
      >>> add_sample(0.0)
      [0.0]
      >>> add_sample(1.0)
      [0.0, 1.0]
      >>> add_sample(2.0)
      [0.0, 1.0, 2.0]
      ```
    ]
  )

  Use `None` and create a new list inside the function:

  #grid(
    columns: (3fr, 1fr),
    rows: 2,
    column-gutter: 1em,
    row-gutter: (1em, 5em),
    [
    ```python
    def add_sample(value: float, samples: list[float] | None = None) -> list[float]:
        samples = [] if samples is None else samples
        samples.append(value)
        return samples
    ```
    ],
    [
      ```output
      >>> add_sample(0.0)
      [0.0]
      >>> add_sample(1.0)
      [1.0]
      >>> add_sample(2.0)
      [2.0]
      ```
    ]
  )
]

#slide(title: "Compare floating-point values deliberately")[
  ```python
  total = 0.1 + 0.2
  total == 0.3  # False
  ```

  Use a tolerance appropriate for the domain:

  ```python
  import math
  import pytest

  math.isclose(total, 0.3, rel_tol=1e-9)
  assert total == pytest.approx(0.3, rel=1e-9)
  ```

  Boundary cases still need tests; type checking cannot find a wrong `<` where `<=` was intended.
]

#slide(title: "Do not silence failures")[
  A broad exception handler can silently turn bad input into plausible output:

  ```python
  try:
      return float(text)
  except Exception:
      return 0.0
  ```

  Catch only errors you can handle, and retain useful context:

  ```python
  try:
      return float(text)
  except ValueError as error:
      raise ValueError(f"Invalid measurement: {text!r}") from error
  ```
]

#slide(title: "Missing is not the same as falsy")[
  `0`, `0.0`, empty containers, and `None` are all falsy, but they do not necessarily mean the same thing:

  ```python
  def effective_tolerance(tolerance: float | None) -> float:
      if not tolerance:
          return 0.1  # Also replaces a valid 0.0.
      return tolerance
  ```

  If only `None` means "not provided", test for it explicitly:

  ```python
  if tolerance is None:
      return 0.1
  ```
]

#slide(title: "Assertions are not input validation")[
  Assertions are useful in tests and for developer assumptions, but Python can remove them when run with optimization:

  ```python
  assert tolerance >= 0
  ```

  Validate external input with an explicit exception:

  ```python
  if tolerance < 0:
      raise ValueError("tolerance must be non-negative")
  ```
]

#slide(title: "Imports can find the wrong file")[
  #grid(
    columns: (1fr, 1fr),
    gutter: 1em,
    grid.header([*Why does this fail?*], [*What did Python import?*]),
    [
      ```text
      project/
      ├── analysis.py
      └── statistics.py
      ```

      `analysis.py`:

      ```python
      import statistics

      values = [1.0, 2.0, 3.0]
      print(statistics.mean(values))
      ```
    ],
    [
      ```output
      AttributeError: module 'statistics'
      has no attribute 'mean'
      ```

      Inspect the imported module:

      ```python
        print(statistics.__file__)
        ```

        ```output
        .../project/statistics.py
        ```
      ]
    )

    Python found the local file instead of the standard-library module.

    Rename it to something project-specific, such as `sample_statistics.py`.
  ]

#slide(title: "Import-time side effects")[
  Module-level code runs during import. Keep reusable logic in functions and
  command-line execution behind the `__name__` guard:

  ```python
  def main() -> None:
      print("Running analysis")

  if __name__ == "__main__":
      main()
  ```

  The guard prevents `main()` from running when tests or other programs import the module.
]

#slide(title: [Exercise 4: Pitfalls])[
  #align(center + horizon)[
    #set text(size: 1.5em)
    #raw(block: false, lang: "bash", "gh student accept ssciwr-courses pbp-2026-12-10 pitfalls")
  ]
]

#slide(title: [Exercise 4: #raw(block: false, lang: "bash", "gh student accept ssciwr-courses pbp-2026-12-10 pitfalls")])[

  #grid(
    columns: (1fr, 1fr),
    rows: 2,
    gutter: 1em,
    [
      1. Add a test that checks record_warning with default argument.
      ```python
      def test_record_warning_uses_a_fresh_default() -> None:
          assert record_warning("first") == ["first"]
          assert record_warning("second") == ["second"]
      ```

      2. Fix the mutable default argument.
      ```python
      def record_warning(
          message: str,
          warnings: list[str] | None = None,
      ) -> list[str]:
          if warnings is None:
              warnings = []
          warnings.append(message)
          return warnings
      ```
    ],
    [
      3. Add test for sum of two measurements.
      ```python
      def test_total_value_uses_approximate_float_comparison() -> None:
          measurements = [
              Measurement("A", 0.1, "mm"),
              Measurement("B", 0.2, "mm"),
          ]

          assert total_value(measurements) == pytest.approx(0.3)
      ```

      4. Test that zero is a valid tolerance.
      ```python
      def test_zero_is_a_valid_tolerance() -> None:
        assert effective_tolerance(0.0) == 0.0
      ```


    ]
  )
]
#slide(title: [Exercise 4: #raw(block: false, lang: "bash", "gh student accept ssciwr-courses pbp-2026-12-10 pitfalls")])[

  #grid(
    columns: (1fr, 1fr),
    rows: 2,
    gutter: 1em,
    [
      5. Fix `effective_tolerance`.
      ```python
      def effective_tolerance(requested: float | None) -> float:
          """Return the requested tolerance or the workflow default."""
          if requested is None:
              return DEFAULT_TOLERANCE
          return requested
      ```
      6. Test that invalid measurements raise an error.
      ```python
        def test_parse_invalid_measurement() -> None:
            with pytest.raises(ValueError, match="not-a-number"):
                parse_measurement("A5", "not-a-number", "C")
      ```
    ],
    [
      7. Let possible errors propagate and do not invent replacement values.
      ```python
      def parse_measurement(sample_id: str, text: str, unit: str) -> Measurement:
          """Parse one measurement exported by an instrument."""
          value = float(text)
          return Measurement(sample_id, value, unit)
      ```

      8. Run #raw(block: false, lang: "bash", "python -m pytest") again.
      9. Run #raw(block: false, lang: "bash", "ruff check --fix .") and #raw(block: false, lang: "bash", "ruff format .")
      10. Run #raw(block: false, lang: "bash", "gh student submit") for submitting.
    ]
  )
]


= Practical Python Patterns

#slide(title: "Practical Python Patterns")[
  Python provides small, composable tools that make programs easier to
  understand, use correctly, and maintain.

  This section covers patterns for:

  - communicating intent clearly
  - modeling structured data explicitly
  - handling paths and resources safely
  - making runtime behavior observable
  - expressing common iterations directly
]

#slide(title: "Docstrings")[
  #grid(
    columns: (3fr, 4fr),
    gutter: 1em,
    [
      \u{2718}
      ```python
      def some_function(par1: str, par2: str) -> str:
          return par1 + "/" + par2 + ".txt"
      ```
    ],
    [
      \u{2714}
      ```python
      def some_function(par1: str, par2: str) -> str:
          """Combine strings.

          Args:
              par1: First string.
              par2: Second string.

          Returns:
              A string composed of two input strings, divided by a forward slash.
          """
          return par1 + "/" + par2 + ".txt"
      ```
    ]
  )

  #grid(
    columns: (1fr, 2fr, 1fr),
    [Shift + Tab shows useful info:],
    align(center)[
      #figure(
        image("figures/docstring_jupyter.png", width: 100%),
      )
    ],
    []
  )
]

#slide(title: "f-strings")[
  Use f-strings for readable string interpolation:
  #grid(
    rows: 2,
    gutter: 1em,
    [
      \u{2718} (not wrong)
      ```python
      sample_id = "A5"
      temperature = 21.378

      message = "Sample " + sample_id + " measured " + str(temperature) + " C"
      ```
    ],
    [
      \u{2714} (better)
      ```python
      sample_id = "A5"
      temperature = 21.378

      message = f"Sample {sample_id} measured {temperature:.1f} C"
      ```
      The variable stays near the text that explains it.
    ]
  )

]

#slide(title: "pathlib")[
  `pathlib.Path` represents file system paths as objects instead of fragile strings.

  String-based path handling \u{2718} (not wrong):

  ```python
  filename = data_dir + "/" + sample_id + ".csv"
  ```

  Path-based handling \u{2714} (better):

  ```python
  from pathlib import Path

  data_dir = Path("data")
  filename = data_dir / f"{sample_id}.csv"
  ```
  Uses appropriate paths depending on the OS (don't worry about "/" or "\\" anymore.)
]

#slide(title: "pathlib methods and benefits")[
  Benefits:

  - clearer path joining with `/`
  - fewer operating-system assumptions
  - convenient methods for common file operations
  - easier testing with temporary directories

  #grid(
    columns: (1fr, 2fr, 2fr),
    gutter: 1em,
    [
      ```python
      path.exists()
      path.is_file()
      path.iterdir()
      path.parent
      path.name
      path.suffix
      path.stem
      ```
    ],
    [
      ```python
      output_dir = Path("results")
      output_dir.mkdir(parents=True, exist_ok=True)
      ```
    ],
    [
      ```python
      with open(path) as f:
          ...
      ```
      ```python
      text = path.read_text()
      path.write_text("hello")
      ```
    ]
  )
]

#slide(title: "Relative paths depend on the working directory")[
  `Path("data/results.csv")` is resolved relative to the current working directory, which may differ between a terminal, an editor, and CI.

  Prefer passing paths into reusable functions. At the application boundary, choose the base directory explicitly:

  ```python
  from pathlib import Path

  def load_results(path: Path) -> str:
      return path.read_text(encoding="utf-8")

  project_dir = Path(__file__).parent
  load_results(project_dir / "data" / "results.csv")
  ```
]

#slide(title: "Dataclasses make records explicit")[
  Use a dataclass for a small record with a known set of named fields:

  #grid(
    columns: (1fr, 1fr),
    gutter: 1em,
    [
    \u{2718} (not wrong)
    ```python
    class Point:
        def __init__(self, x: float, y: float):
            self.x = x
            self.y = y

        def __repr__(self):
            return f"Point(x={self.x!r}, y={self.y!r})"

        def __eq__(self, other):
            if not isinstance(other, Point):
                return NotImplemented
            return self.x == other.x and self.y == other.y
    ```
    ],
    [
    \u{2714} (better)
    ```python
    from dataclasses import dataclass

    @dataclass(frozen=True, slots=True, order=True)
    class Point:
        x: float
        y: float
    ```
    Generates initializer, a readable representation, and value-based equality. The annotations document the fields, but do not validate values at runtime.

    `frozen=True`: prevents reassignment of fields.
    `slots=True`: generally reduces memory use.
    `order=True`: generates <, <=, >, and >= (in field order).
    ]
  )
]

#slide(title: "Mutable fields need a factory")[
  Dataclasses reject a list as a direct default. Give each instance its own list with `default_factory`:

  #grid(
    columns: (1fr, 1fr),
    gutter: 1em,
    [
    \u{2718}
    ```python
    @dataclass
    class Mesh:
        vertices: list = []
    ```
    ```python
    ValueError: mutable default <class 'list'> for field vertices is not allowed: use default_factory
    ```
    This would conceptually risk all instances sharing the same list, so dataclasses reject it.
  ],
  [
    \u{2714}
    ```python
    @dataclass
    class SamplingRun:
        values: list[float] = field(default_factory=list)
    ```
    This is the dataclass equivalent of avoiding a mutable default argument. Factories also work for dictionaries, sets, and more complex defaults.
  ]
  )
]

#slide(title: "Dataclasses in scientific workflows")[
  Dataclasses are useful when:

  - each record has the same known set of fields
  - values should travel with metadata such as units or sample identifiers
  - functions pass the same record between processing stages
  - equality and readable output make tests and debugging easier

  It is especially suitable for configuration objects, coordinates, simulation parameters, records, and intermediate results.

  They are often clearer than parallel lists or dictionaries with repeated string keys. They are not a replacement for large numerical arrays or tables; choose a container that matches the data and operations.
]

#slide(title: "logging")[
  Use `logging` for reusable code and `print` for small one-off scripts or final user-facing output.



  #grid(
    columns: (1fr, 1fr),
    gutter: 1em,
    [
      \u{2718}
      ```python
      def load_samples(path):
          print("Loading samples from %s", path)
      ```
    ],
    [
      \u{2714}
      ```python
      import logging

      logger = logging.getLogger(__name__)

      def load_samples(path):
          logger.info("Loading samples from %s", path)
      ```
    ]
  )
  #grid(
    columns: (1fr, 1fr),
    gutter: 1em,
    [
      Every log message has a severity level:
      ```python
      logging.debug("Detailed diagnostic information")
      logging.info("Program started")
      logging.warning("Something looks suspicious")
      logging.error("Something failed")
      logging.critical("Something went very badly wrong")
      ```
    ],
    [
      At the application entry point, choose the desired level of the logger:
      ```python
      logging.basicConfig(level=logging.INFO)

      logging.debug("debug")      # not shown
      logging.info("info")        # shown
      logging.warning("warning")  # shown
      logging.error("error")      # shown
      ```
    ]
  )
]

#slide(title: "Context managers")[
  Use context managers for resources that must be cleaned up:

  #grid(
    columns: (1fr, 1fr),
    gutter: 1em,
    [
    \u{2718}
    ```python
    from pathlib import Path

    path = Path("results.txt")

    handle = path.open("w")
    handle.write("done\n")
    handle.close()
    ```
    ],
    [
    \u{2714}
    ```python
    from pathlib import Path

    path = Path("results.txt")

    with path.open("w") as handle:
        handle.write("done\n")
    ```
    The file is closed even if an error occurs inside the block.
    ]
  )
]

#slide(title: "enumerate and zip")[
  #grid(
    columns: (6fr, 7fr),
    rows: 2,
    gutter: 1em,
    grid.header([*enumerate*], [*zip*],),
    [
      \u{2718} (not wrong)
      ```python
      for index in range(len(values)):
          value = values[index]
          print(index, value)
      ```
    ],
    [
      \u{2718} (not wrong)
      ```python
      for index in range(len(sample_ids)):
          sample_id = sample_ids[index]
          temperature = temperatures[index]
          print(sample_id, temperature)
      ```
    ],
    [
      \u{2714} (better)
      ```python
      for index, value in enumerate(values):
          print(index, value)
      ```
    ],
    [
      \u{2714} (better)
      ```python
      for sample_id, temperature in zip(sample_ids, temperatures):
          print(sample_id, temperature)
      ```
    ]
  )
]

#slide(title: [Exercise 5: Better python])[
  #align(center + horizon)[
    #set text(size: 1.5em)
    #raw(block: false, lang: "bash", "gh student accept ssciwr-courses pbp-2026-12-10 readable-python")
  ]
]

#slide(title: [Exercise 5: #raw(block: false, lang: "bash", "gh student accept ssciwr-courses pbp-2026-12-10 readable-python")])[

  #grid(
    columns: (1.1fr, 1fr),
    rows: 2,
    gutter: 1em,
    [
      ```python
      @dataclass(frozen=True, slots=True)
      class Measurement:
          """A measured value together with
          its scientific context.
          """

          sample_id: str
          value: float
          unit: str
      ```
    ],
    [
      ```python
      def report_path(output_dir: Path, sample_id: str) -> Path:
          """Return the path for one sample report.

          Returns:
              The path of the sample report.

          """
          return output_dir / f"{sample_id}.txt"
      ```
    ],
  )
  #grid(
    columns: (1.1fr, 1fr),
    rows: 2,
    gutter: 1em,
    [
      ```python
      def render_report(measurement: Measurement) -> str:
          return (
              f"Sample {measurement.sample_id}: "
              f"{measurement.value:.2f} {measurement.unit}\n"
          )
      ```
    ],
    [
      ```python
      def save_report(path: Path, report: str) -> None:
          path.parent.mkdir(parents=True, exist_ok=True)
          with path.open("w", encoding="utf-8") as handle:
              handle.write(report)
      ```
    ]
  )
]

#slide(title: [Exercise 5: #raw(block: false, lang: "bash", "gh student accept ssciwr-courses pbp-2026-12-10 readable-python")])[
  ```python
    from dataclasses import FrozenInstanceError
    import pytest

    def test_measurements_have_value_equality() -> None:
        assert Measurement("A5", 21.35, "C") == Measurement("A5", 21.35, "C")

    def test_measurements_with_different_fields_are_unequal() -> None:
        assert Measurement("A5", 21.35, "C") != Measurement("A5", 22.0, "C")

    def test_measurements_are_frozen() -> None:
        measurement = Measurement("A5", 21.35, "C")

        with pytest.raises(FrozenInstanceError):
            measurement.value = 22.0

    def test_report_path_is_a_path(tmp_path: Path) -> None:
        assert report_path(tmp_path, "A5") == tmp_path / "A5.txt"

    def test_save_report_creates_parent_directories(tmp_path: Path) -> None:
        path = report_path(tmp_path / "reports" / "accepted", "A5")
        save_report(path, "Sample A5: 21.35 C\n")
        assert path.read_text(encoding="utf-8") == "Sample A5: 21.35 C\n"
  ```
]

= Comment on AI/LLM usage

#slide(title: "AI/LLM usage")[
  1. Ask for best practices.
  2. Ask for modern Python.
  3. Ask for tests.
  4. Ask for documentation comments.

  Example `AGENTS.md`:
  ```text
  This is a collection of my analysis scripts. Please write modern Python (3.11 or higher), apply common best practice techniques, and write reasonable tests in the test/ directory. Each (public) function should have a reasonable documentation comment that explains at least the input parameters and the ouptut.

  Run "ruff --check .", "ruff --format .", and "mypy ." to validate any changes.
  ```

  5. Use a CLI agent (e.g., Codex), then you don't have to copy-paste code into a chat.
]
