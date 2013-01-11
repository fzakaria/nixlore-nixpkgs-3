From: "chaoflow" <chaoflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/38] Python recursivePthLoader in action
Date: Fri, 11 Jan 2013 12:44:31 +0000
Message-ID: <258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258
X-GitHub-Login: chaoflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove pth loader (site.py) from module, instead propagate the recursivePthLoader (#222). This allows recursive pth loading, which is needed for modules that themselves depend on modules. It also avoids special treatment / a collision of theses site.py files. The recursivePthLoader itself is not included in the pth file generated for propagatedBuildInputs (#257).

pth files are not generated anymore for buildInputs (#210), but only for propagatedBuildInputs. the build process, usually easy_install, is responsible to generate a pth file with the runtime dependencies. Use propagatedBuildInputs if this fails, e.g. for matplotlib.

Further cleanup that also results in recompilation of everything depending on python:
- prefix setuptools (`python-setuptools` instead of `setuptools`)
- man page naming consistency (#68)

Package fixes that make use of the pth loader:
- pygobject
- pygtk

Packages now also available for 2.6
- pycairo
- pygobject
- pygtk/pygtkGlade

Release file for hydra python-rework jobset: release-python.nix

---
GitHub: https://github.com/NixOS/nixpkgs/pull/258
base-commit: d3e54e01258cbb1d7b50ff9f1b424c7b14a4ab22
