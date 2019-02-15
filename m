From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Should Lektor be packaged as Python application?
Date: Fri, 15 Feb 2019 10:51:57 +0000
Message-ID: <55820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55820
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

[Lektor](https://www.getlektor.com/) is currently [packaged as a Python library](https://github.com/nixos/nixpkgs/blob/fe16c54d1a7311cf6e42254e4c39cbf30913360e/pkgs/development/python-modules/lektor/default.nix#L18), i.e. [using `buildPythonPackage`](https://nixos.org/nixpkgs/manual/#packaging-a-library). Its primary use seems to be as an application, so I wonder whether it should be packaged as one, either additionally to the library by [using `toPythonApplication`](https://nixos.org/nixpkgs/manual/#topythonapplication-function) or instead of it, [using `buildPythonApplication`](https://nixos.org/nixpkgs/manual/#buildpythonapplication-function).

### Steps to reproduce

Try to get started with Lektor. You'll notice you're more likely to use its executables than `import`ing it in your own Python code.

## Technical details

n/a

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55820
