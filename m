From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: aacskeys fails to build
Date: Sat, 08 Dec 2018 17:05:31 +0000
Message-ID: <51744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51744
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Package `aacskeys` is broken, it fails to build.

### Steps to reproduce
```
$ nix-build '<nixpkgs>' -A aacskeys
these derivations will be built:
  /nix/store/j4vqzhnk13sqhx1l1awhnbqqy7v90gj5-aacskeys-0.4.0e.drv
building '/nix/store/j4vqzhnk13sqhx1l1awhnbqqy7v90gj5-aacskeys-0.4.0e.drv'...
unpacking sources
unpacking source archive /nix/store/nbv258sg9rv45d1jx9n2iqaw1rdaipil-aacskeys_0.4.0e.orig.tar.gz
source root is aacskeys-0.4.0e
setting SOURCE_DATE_EPOCH to timestamp 1336667256 of file aacskeys-0.4.0e/src/aacskeys.cpp
patching sources
configuring
configure flags: gmake
/nix/store/1zfbgqdnivwzmmmh8spjv2npm6agvja1-premake-3.7/nix-support/setup-hook: line 12: premake3: command not found
builder for '/nix/store/j4vqzhnk13sqhx1l1awhnbqqy7v90gj5-aacskeys-0.4.0e.drv' failed with exit code 127
error: build of '/nix/store/j4vqzhnk13sqhx1l1awhnbqqy7v90gj5-aacskeys-0.4.0e.drv' failed
```
## Technical details
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.72, NixOS, 19.03.git.46651b8 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.2`
 - nixpkgs: `/etc/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51744
