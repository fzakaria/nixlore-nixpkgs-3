From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bootstrap and sandbox shells miss getopts
Date: Thu, 15 Feb 2018 18:39:42 +0000
Message-ID: <35014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35014
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

See in title. This breaks build of `acl` and `attr` among other things. The problem arises from `install-sh` using `getopts`.

This is not strictly Nix issue -- one can argue that `install-sh` should be `patchShebangs`ed to use proper shell. However during bootstrap builds Busybox shell is used with configuration which doesn't support `getopts`.

### Steps to reproduce

1. Use `nixUnstable`;
2. Try to build `attr` from source.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.2, NixOS, 18.03.git.e22d2b0 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0pre5889_c287d731`
 - channels(abbradar): `""`
 - nixpkgs: `/home/abbradar/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35014
