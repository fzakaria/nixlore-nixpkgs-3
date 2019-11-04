From: "mudrii" <mudrii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fwupdmgr Failed to connect to daemon: Error calling StartServiceByName for org.freedesktop.fwupd:
Date: Mon, 04 Nov 2019 12:19:16 +0000
Message-ID: <72775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72775
X-GitHub-Login: mudrii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Error during a run of the fwupdmgr
**Failed to connect to daemon: Error calling StartServiceByName for org.freedesktop.fwupd: GDBus.Error:org.freedesktop.systemd1.NoSuchUnit: Unit fwupd.service not found.**


**To Reproduce**
Steps to reproduce the behaviour:
1. install package fwupd
2. run fwupdmgr

**Expected behaviour**
run the application

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.8, NixOS, 19.09.1019.c5aabb0d603 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.1019.c5aabb0d603, home-manager, unstable-20.03pre196586.b943338ea58"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
@jtojnar


The fix is to explicitly enable fwupd.enable = true;  in service
```
services.fwupd.enable = true;
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72775
