From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Random test failures in nixos.tests.boot.biosUsb
Date: Wed, 25 May 2016 09:31:20 +0000
Message-ID: <15690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15690
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

http://hydra.nixos.org/build/36146783:

```
machine# ISOLINUX 6.04   Copyright (C) 1994-2015 H. Peter Anvin et al
machine# CHS: Error 0c00 reading sector 4220 (4/2/63)
machine# EDD: Error 0c00 reading sector 4220
error: timed out waiting for the VM to connect
```

Note: error 0c00 = unsupported track or invalid media (http://www.ctyme.com/intr/rb-0606.htm#Table234)

http://hydra.nixos.org/build/36146731 reaches the syslinux menu, then hangs loading the initrd:

```
Loading /boot/bzImage... ok
error: timed out waiting for the VM to connect
```

http://hydra.nixos.org/build/35988622:

```
machine# ISOLINUX 6.04   Copyright (C) 1994-2015 H. Peter Anvin et al
error: timed out waiting for the VM to connect
```

http://hydra.nixos.org/build/36146446:

```
Loading /boot/bzImage... CHS: Error 0c00 reading sector 11339 (11/3/63)
machine# EDD: Error 0c00 reading sector 11339
error: timed out waiting for the VM to connect
```

Haven't been able to reproduce these locally, so it might be triggered by high load on the host.

This may be a QEMU USB emulation issue. It doesn't appear to affect the USB UEFI boot test though.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15690
