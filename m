From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pythonPackages causes nix-shell to be impure
Date: Sun, 12 Jan 2020 21:50:54 +0000
Message-ID: <77579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77579
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Suppose I have a shell.nix like so:
```
{ pkgs ? import <nixpkgs> {}}:
pkgs.python3Packages.jupyter_core
```
The result of `nix-shell --pure /my/path/to/shell.nix` depends on if the current working directory contains a `setup.py` or not. If so, this will be built and included in the shell. This is undesirable as it introduces an impure dependency that can be very tricky to troubleshoot.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77579
