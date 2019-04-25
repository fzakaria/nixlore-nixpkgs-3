From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pyhamcrest is packaged as an application instead of a library
Date: Thu, 25 Apr 2019 13:46:31 +0000
Message-ID: <60213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60213
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

pyhamcrest is packaged using buildPythonApplication.  However, pyhamcrest is a library and not an application.

### Steps to reproduce

Try to install pyhamcrest and then import it.  You cannot.

## Technical details
```
exarkun@baryon:~/Environments/pyhamcrest]$ cat default.nix
{ pkgs ? import <nixpkgs> {} }:
(pkgs.python27.withPackages (
  ps: [
    ps.pyhamcrest
  ]
)).env

[exarkun@baryon:~/Environments/pyhamcrest]$ nix-shell --command 'python -c "import hamcrest"'
Traceback (most recent call last):
  File "<string>", line 1, in <module>
ImportError: No module named hamcrest

[exarkun@baryon:~/Environments/pyhamcrest]$ 
```
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
[exarkun@baryon:~/Environments/pyhamcrest]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.34, NixOS, 19.03.172231.7b36963e7a7 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60213
