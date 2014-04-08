From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix some USB keyboards not working in initrd shell
Date: Tue, 08 Apr 2014 13:47:25 +0000
Message-ID: <2169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2169
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, here is the story. Some USB keyboards have special HID drivers (e. g. my Logitech Wireless Illuminated Keyboard). If this special modules are enabled, generic HID driver will just ignore corresponding devices. See [this kernel patch](https://lkml.org/lkml/2012/2/13/117).
As a result, those keyboards won't work in the initrd debug shell, since now only the generic `usbhid` module is included.

This patch makes `nixos-generate-config` detect this hardware and include necessary modules in `boot.initrd.availableKernelModules`.

_P.S. All the magic constants are directly from the Kernel sources._

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2169
base-commit: 3ce6ce149e8f9c27367c94c3c024ab04be89e7eb
