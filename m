From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Coreutils build fails with ZFS filesystem
Date: Mon, 08 Jul 2019 20:39:51 +0000
Message-ID: <64459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64459
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Coreutils build fails when building in a ZFS filesystem (at least I highly suspect that to be the cause), due to a test failure:
```
FAIL: tests/du/basic
====================

--- exp 2019-07-08 20:30:19.141329213 +0000
+++ out 2019-07-08 20:30:19.124329113 +0000
@@ -1,7 +1,7 @@
 1      d/sub/2
 2      d/sub
-9      d/1
-12     d
+1      d/1
+4      d
 ===
 2      d/sub
 10     d
FAIL tests/du/basic.sh (exit status: 1
```


### Steps to reproduce
Try to build coreutils such that the build directory is in ZFS.


## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.57, NixOS, 19.09.git.d543e4f (Loris)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - nixpkgs: `/etc/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64459
