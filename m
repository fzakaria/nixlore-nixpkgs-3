From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sudo/capabilities are badly broken on nixos-unstable
Date: Sat, 11 Nov 2017 06:04:05 +0000
Message-ID: <31516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31516
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```sh
peter@dolores:~ $ sudo ls
sudo: /nix/store/3xsjm8rfpy0ysfjs1pcybj33fsigszgp-wrapper.c:203: main: Assertion `!(st.st_mode & S_ISUID) || (st.st_uid == geteuid())' failed.
[1]    13981            sudo ls

peter@dolores:~ $ ./ping
cannot raise the capability into the Ambient set
: Operation not permitted
```

I'm trying to figure out what was the latest working version.

### Steps to reproduce

1. Upgrade to latest nixos-unstable


## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.13.12, NixOS, 18.03.git.03fb63f4fa3M (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-18.03pre117327.3fe7cddc30"`
 - channels(peter): `""`
 - nixpkgs: `/home/peter/src/active/nixpkgs_unstable`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31516
