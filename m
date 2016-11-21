From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "callPackage /dir/with-trailing-slash/ {}" throws misleading error
Date: Mon, 21 Nov 2016 22:43:59 +0000
Message-ID: <20621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20621
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
$ nix-repl '<nixpkgs>'
nix-repl> pkgs.callPackage /tmp/mytest/ {}
error: value is a set while an integer was expected, at (string):1:1
```
By removing the trailing slash, everything is fine:
```
nix-repl> pkgs.callPackage /tmp/mytest {}
«derivation /nix/store/6wyvf5wwx2cxic6ydxgaky6mq22m2c14-bash-4.3-p48.drv»
```
Contents of /tmp/mytest:
```
$ cat /tmp/mytest/default.nix 
{ pkgs }:

pkgs.bash
```
It took a while to figure out that I simply had to remove the slash :-/

## Technical details

* System: 16.09.1066.417e04f (Flounder)
* Nix version: 1.11.4

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20621
