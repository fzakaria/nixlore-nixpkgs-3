From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: parted: build failure
Date: Sat, 02 Mar 2019 23:13:04 +0000
Message-ID: <56737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56737
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
GNU parted fails to build (be it on master, unstable, 18.09 or random commits from last year or 2015) because the test 0000 is failing.
t0000-basic.log:
```
parted (GNU parted) 3.2
Copyright (C) 2014 Free Software Foundation, Inc.
License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>.
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.

Written by <http://git.debian.org/?p=parted/parted.git;a=blob_plain;f=AUTHORS>.
--- exp 2019-03-02 22:22:55.534192084 +0000
+++ out 2019-03-02 22:22:55.527192037 +0000
@@ -1,3 +1,3 @@
 WARNING: You are not superuser.  Watch out for permissions.
 Warning: The existing disk label on DEVICE will be destroyed and all data on this disk will be lost. Do you want to continue?
-Yes/No? y
+Yes/No?
\ No newline at end of file
```
## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.20.0, NixOS, 18.09.2275.060bcd6df50 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.2280.80754f5cfd6, nixos-unstable-19.09pre171582.26d8a8c0eb2"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56737
