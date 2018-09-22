From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/iso-image: fix 32bit UEFI boot
Date: Sat, 22 Sep 2018 22:27:21 +0000
Message-ID: <47196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47196
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The UEFI iso image for i686 didn't boot. Because the default boot file was incorrectly named `bootx32.efi`, the firmware didn't find it and dropped down to the UEFI shell.

This caused two tests to fail: [`tests.boot.uefiUsb.i686-linux`](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.boot.uefiUsb.i686-linux)  and  [`tests.boot.uefiCdrom.i686-linux`](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.boot.uefiCdrom.i686-linux) 

The correct name for 32bit is `bootia32.efi` (which is a little inconsistent with `bootx64.efi` for 64bit.)

ZHF #45960, please backport.

###### Things done

- [x] the two tests pass now

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/47196
base-commit: 3bc7ad936470dfdf88da527d6d54a3aaf6a56437
