From: "sid-kap" <sid-kap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Issue using pandoc and pdflatex
Date: Tue, 25 Apr 2017 23:13:02 +0000
Message-ID: <25224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25224
X-GitHub-Login: sid-kap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
It fails with the following error:
```
these derivations will be built:
  /nix/store/vi2h9y86habvy1f93v5fwv8j40yfnrvg-test.drv
building path(s) ‘/nix/store/695xy91z65qhqiwyf224588n9ybdfada-test’
! LaTeX Error: File `article.cls' not found.

Type X to quit or <RETURN> to proceed,
or enter new name. (Default extension: cls)

Enter file name: 
! Emergency stop.
<read *> 
         
l.2 \usepackage

pandoc: Error producing PDF
builder for ‘/nix/store/vi2h9y86habvy1f93v5fwv8j40yfnrvg-test.drv’ failed with exit code 43
error: build of ‘/nix/store/vi2h9y86habvy1f93v5fwv8j40yfnrvg-test.drv’ failed
```
### Steps to reproduce

In `test.md`, add some text.
```nix
let
  pkgs = import <nixpkgs> {};
in
  pkgs.runCommand "test" {
    buildInputs = [
      pkgs.pandoc
      pkgs.texlive.combined.scheme-basic
    ];
    rootFile = ./test.md;
  } ''
    mkdir -p $out
    pandoc $rootFile -o $out/test.pdf
  ''
```
## Technical details

* System: 17.03.1033.99dfb6dce3 (Gorilla)
* Nix version: nix-env (Nix) 1.11.8
* Nixpkgs version: "17.03.1033.99dfb6dce3"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25224
