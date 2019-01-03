From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python: fix cross-compilation of extension modules
Date: Thu, 03 Jan 2019 15:38:18 +0000
Message-ID: <53320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53320
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The changes in https://github.com/NixOS/nixpkgs/pull/53123 improve the cross-compilation situation of Python. It's now possible to produce functioning cross-compiled Python packages. 

Neither the interpreter nor the packages will depend on the build machine. It does involve in both the interpreter and `wrapPythonPrograms` an ugly hack to rewrite shebangs from build Python to host Python. This is a general issue discussed in https://github.com/NixOS/nixpkgs/issues/33956. In this case I think we should somehow instruct `distutils` of our host Python.

Cross-compiling extension modules still fails. In the interpreter build we've nuked references to the compiler, and that seems to be an issue. When not cross-compiling, all goes fine though. 

### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53320
