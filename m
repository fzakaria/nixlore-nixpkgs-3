From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Redundant DHCP support in initrd
Date: Wed, 03 Feb 2016 12:09:28 +0000
Message-ID: <12795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12795
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the followup to https://github.com/NixOS/nixpkgs/commit/cc925d0506ab2a049d5ee55c1173950073ed307f#commitcomment-15838365. It's more for discussion than for merge now! There may be some problems of old DHCP support via `ip=dhcp`, so this needs a comment from @edolstra. Notice that I haven't tested changes for `amazon-image.nix`!

One more thing that @edolstra pointed out is that `ipconfig` from `mkinitcpio-net-utils` seems redundant there when we have BusyBox. It's there only because it is tedious to parse `ip=` string by ourselves, but we may want to do this is future. On the other hand, `ipconfig` is only 28K in size and is there only if initrd networking is enabled, so this maybe is not so relevant.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12795
base-commit: ca21ae0eda4cf0713d92b0f70f9f43cb1a28be7f
