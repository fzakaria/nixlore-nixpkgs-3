From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python nix-shell instructions not working
Date: Thu, 07 Dec 2017 06:01:20 +0000
Message-ID: <32399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32399
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I read these instructions but they don't work:
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.md#load-environment-from-nix-expression
Python isn't found in the created environment.

### Steps to reproduce

Write `shell.nix` file with content:
```
with import <nixpkgs> {};
python3.withPackages (ps: [ps.numpy])
```
Activate the shell with `nix-shell` in the same directory as `shell.nix` is located. Running `python` gives error `python: command not found`.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.66, NixOS, 18.03.git.3eccd0b (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.15`
 - nixpkgs: `/etc/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32399
