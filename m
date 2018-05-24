From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: boot.initrd.network.enable: udhcpc does only three retries, logic finicky
Date: Thu, 24 May 2018 07:40:32 +0000
Message-ID: <41012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41012
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/initrd-network.nix#L106

By default `udhcpc` only does three retries (one per second) and aborts afterwards. Which is not a lot of tries in home networks with slow routers. Afterwards, it doesn’t abort but tries to continue with the boot (which obviously fails if the network connection was needed).

A [recent commit](https://github.com/NixOS/nixpkgs/commit/ddf13e6646d7c9af1e9c86d42563756944c32b85) seems to have added another option (`udhcpc.extraArgs`) for that purpose, but that has no semantic value at all.

I’d suggest enabling infinite retries by default and maybe add an option to restrict it instead.

cc @ddz @fpletz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41012
