From: "cryptism" <cryptism@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: UEFI-booted NixOS keeps at least 2 generations in the boot table
Date: Thu, 05 Feb 2015 14:37:24 +0000
Message-ID: <6175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6175
X-GitHub-Login: cryptism
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had an identical issue outlined in #3542, where generations were being kept on the boot table. Calling `nix-collect-garbage -d` then `nixos-rebuild switch` would purge most of the generations from the boot table, but (I expect) since the generation that called for the rebuild is still being held at this point, it doesn't get purged, leaving a minimum of two generations in your boot table.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6175
