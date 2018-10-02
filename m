From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] initrd.network: support predictable interface names
Date: Tue, 02 Oct 2018 15:57:39 +0000
Message-ID: <47664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47664
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Copy of main commit msg:
When `initrd.network.enable` and `networking.usePredictableInterfaceNames`
are enabled, apply predictable interface naming in initrd.

This also fixes a bug:
Previously, setting `initrd.network.enable` effectively disabled option
`networking.usePredictableInterfaceNames`.
Reason: Interfaces brought up in initrd are not renamed by udev in boot
stage 2. So the unpredictable names assigned in initrd remained
unchanged after booting.

Implementation notes:
udhcpc uses eth0 as the default interface.
When predictable names are enabled, use the lexicographically
first Ethernet interface (en*) instead.

##### Things done:
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))

---
GitHub: https://github.com/NixOS/nixpkgs/pull/47664
base-commit: 4d1abc44199c8957105f538119c2d19d67aee26f
