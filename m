From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [19.03] pytest-dependency fails to build
Date: Fri, 26 Apr 2019 02:06:10 +0000
Message-ID: <60239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60239
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

This expression fails to build on 19.03:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/pytest-dependency/default.nix

The problem is that its checkPhase is not correct as the `pytest` command cannot be found. I believe that `pytest` should be in the `checkInputs` for it to succeed.

### Steps to reproduce

Run the below inside `nix repl`

```
pkgs = import (fetchTarball https://github.com/NixOS/nixpkgs-channels/archive/cf3e277dd0bd710af0df667e9364f4bd80c72713.tar.gz) {}
:b pkgs.python3Packages.pytest-dependency
```

The error is:

```
nix-repl> :b pkgs.python3Packages.pytest-dependency 
builder for '/nix/store/jcxfjkd3vazv36jmd2728xp9zr1kvqzs-python3.7-pytest-dependency-0.4.0.drv' failed with exit code 127; last 10 log lines:
  Successfully installed pytest-dependency-0.4.0
  /build/pytest-dependency-0.4.0
  post-installation fixup
  shrinking RPATHs of ELF executables and libraries in /nix/store/35gx0xf8f9j1jiwmmy7ly2hx3gvxzjkq-python3.7-pytest-dependency-0.4.0
  strip is /nix/store/0y7jmqnj48ikjh37n3dl9kqw9hnn68nq-binutils-2.31.1/bin/strip
  stripping (with command strip and flags -S) in /nix/store/35gx0xf8f9j1jiwmmy7ly2hx3gvxzjkq-python3.7-pytest-dependency-0.4.0/lib 
  patching script interpreter paths in /nix/store/35gx0xf8f9j1jiwmmy7ly2hx3gvxzjkq-python3.7-pytest-dependency-0.4.0
  checking for references to /build/ in /nix/store/35gx0xf8f9j1jiwmmy7ly2hx3gvxzjkq-python3.7-pytest-dependency-0.4.0...
  running install tests
  /nix/store/63karsgdg7fm3q0if4zfd7apbd8ac1ci-stdenv-linux/setup: line 1311: pytest: command not found
[0 built (1 failed), 8 copied (8.9 MiB), 1.6 MiB DL]
error: build of '/nix/store/jcxfjkd3vazv36jmd2728xp9zr1kvqzs-python3.7-pytest-dependency-0.4.0.drv' failed
```

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.31, Formbay ML 2 A, noversion`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `""`
 - nixpkgs: `/etc/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60239
