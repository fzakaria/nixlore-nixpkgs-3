From: "telent" <telent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xen dom0 doesn't build with efi
Date: Fri, 08 Jan 2016 02:29:13 +0000
Message-ID: <12225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12225
X-GitHub-Login: telent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the time of writing this (4dc7cab40ec9370816bf67b786a35679a1ebf2d1) there is an assertion in 
nixos/modules/virtualizations/xen-dom0.nix which says `Xen currently does not support EFI boot`.  This is certainly true for NixOS but as far as I can tell from Googling is no longer true upstream.

I'm opening this issue to ask if anyone's looking at adding that support (i.e. to boot using gummiboot on annoyingly new hardware that doesn't understand the legacy bios boot process)

I've started work on it and seem to have cajoled it into building a boot.efi but I haven't got as far as running it.  As a relative newbie both to nixpkgs and to Xen I'd welcome any feedback as to whether I'm on the right lines

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12225
