From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Building open-vm-tools fails with error: Deprecated pre-processor symbol [-Werror]
Date: Fri, 18 Oct 2019 03:15:57 +0000
Message-ID: <71311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71311
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Compilation of open-vm-tools started failing:

```
fileLogger.c: In function 'FileLoggerLog':
fileLogger.c:351:13: error: Deprecated pre-processor symbol [-Werror]
    g_static_mutex_lock(&logger->lock);
             ^~~~~~~~~~~~~~~~~~~~~~~~~~
fileLogger.c:351:13: error: g_mutex_lock [-Werror]
    g_static_mutex_lock(&logger->lock);
             ^~~~~~~~~~~~~~
fileLogger.c:390:13: error: Deprecated pre-processor symbol [-Werror]
    g_static_mutex_unlock(&logger->lock);
             ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
fileLogger.c:390:13: error: g_mutex_unlock [-Werror]
    g_static_mutex_unlock(&logger->lock);
             ^~~~~~~~~~~~~~~~
cc1: all warnings being treated as errors
make[2]: *** [Makefile:510: libGlibUtils_la-fileLogger.lo] Error 1
```

**To Reproduce**
Enable vmware guest in `configuration.nix`

```
virtualisation.vmware.guest.enable = true;
```
**Expected behavior**
Works without errors

**Additional context**
I tried adding an overlay to use older gcc:

```
nixpkgs.overlays =
    [ (self: super:
      {
        # override with older gcc
        open-vm-tools = super.open-vm-tools.override { stdenv = super.gcc7Stdenv; };
      })
    ];
```
but it didn't help.

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.75, NixOS, 20.03pre194293.2436c27541b (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(alex): `"home-manager"`
 - channels(root): `"nixos-20.03pre196836.1c40ee6fc44, home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
open-vm-tools
# a list of nixos modules affected by the problem
virtualisation.vmware
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71311
