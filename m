From: "husnoo" <husnoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-shell cannot coerce a set to a string
Date: Fri, 07 Apr 2017 21:47:39 +0000
Message-ID: <24726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24726
X-GitHub-Login: husnoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
error:
```
$ nix-shell
error: cannot coerce a set to a string, at /home/nawal/data/analysis/default.nix:1:6
```
default.nix:
```
with import {};

python.buildEnv.override {
    extraLibs = [ pkgs.pythonPackages.pyramid ];
    ignoreCollisions = true;
}
```
this follows the documentation here: http://nixpkgs.readthedocs.io/en/latest/reference-guide/python.html

## Technical details
```
$ nixos-version 
17.03.git.1f1de8d (Gorilla)
$ nix-env --version
nix-env (Nix) 1.11.8
$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"17.03.git.1f1de8d2e0M"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24726
