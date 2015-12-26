From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python: editable installation mode for multiple packages
Date: Sat, 26 Dec 2015 15:52:14 +0000
Message-ID: <11957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11957
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default Python packages are built and installed in the Nix store. `buildPythonPackage` has a `shellHook` to install a package in editable mode (`pip install -e` or `python setup.py develop`) .
This requires invoking `nix-shell` in the root of the package source tree. A `shell.nix` file is required in which `buildPythonPackage` is called. If the root contains `setup.py` an editable install is done, bypassing the different phases.

This works fine when developing a single package. However, when you're developing multiple packages that need to be accessible from within a single environment, then you cannot install these packages in editable mode. Therefore, what is needed is a way to create a Python environment in which multiple packages can installed in editable mode
# Interface

How to define now whether a package should be installed in editable mode? Without considering implementation details yet I thought of the two following ways:
1. add an `editable` parameter to `buildPythonPackage`. That way, you have maximum flexibility; you simply override a package and set this flag if you want to have an editable installation.
2. add an `editableLibs` parameter to `buildEnv`. Because you will generally want a Python environment, it might make sense to have it here, as it gives you directly an overview of editable installations. A downside would be that contrary to option 1 this doesn't allow any editable installations of packages when used as library in an application.
# Implementation
## `editable` parameter for `buildPythonPackage`

During a normal installation this parameter would be ignored; the parameter is only relevant for the `shellHook`. However, the `shellHook` is only used when `buildPythonPackage` is called directly in the Nix expression. Therefore a `shellHook` in `buildPythonPackage` is not a solution. Perhaps use the `installPhase` for installing in editable mode in case `editable=true`?
## `editableLibs` parameter for `buildEnv`

This is perhaps the easiest solution. Add an `editableLibs` parameter which calls for each item in the list a function that installs the respective item in editable mode.
# Nice to have

Editable installations for all packages, not only for those you have the source locally. Obviously, we would need a place then outside of the store to put the editable sources.

---

Python to-do list: #1819

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11957
