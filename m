From: "retrry" <retrry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ZIP does not support timestamps before 1980
Date: Fri, 25 Nov 2016 15:56:13 +0000
Message-ID: <20716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20716
X-GitHub-Login: retrry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I get this error, when using creating dev environment with nix-shell. How should I go about fixing it?
My default.nix file:
```
with import <nixpkgs> {}; {
    pythonEnv = stdenv.mkDerivation {
        name = "foo";
        buildInputs = [
            stdenv
            libxml2
            libxslt
            vim
            bashInteractive
            python34
            python34Packages.pew
        ];
        shellHook =
        ''
        export SHELL=${bashInteractive}/bin/bash
        pew mktmpenv -r requirements/dev.txt
        '';
    };
}
```
Python requirements/dev.txt file:
```
# requirements/dev.txt
celery>=4.0.0
flower>=0.9.1
requests>=2.12.1
lxml>=3.6.4
pylint>=1.6.4
pep8>=1.7.0

```
Pinging @domenkozar and @FRidh as I know they maintain Python infrastructure.
### Steps to reproduce
Run command nix-shell --pure with given files.

## Technical details

* System: 17.03pre95306.a24728f (Gorilla)
* Nix version: nix-env (Nix) 1.11.4
* Nixpkgs version: 17.03pre95306.a24728f

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20716
