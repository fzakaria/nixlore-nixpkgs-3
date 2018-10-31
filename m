From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Networkd cannot match interface types
Date: Wed, 31 Oct 2018 16:20:27 +0000
Message-ID: <49534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49534
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

We still have custom rules https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/hardware/udev.nix#L120 that were copied from systemd at some point. However our rules are out-dated and break the network units from systemd-networkd that detect container interfaces (the new rules provide more information about the interface type). The fix would be to use the new rules when networkd is enabled and use the old rules otherwise. The new rules are depending on networkd to do the actual rename.
An alternative would be to always rename interfaces with networkd instead.
There is also a test `nixos/tests/predictable-interface-names.nix` that ensures we make all users happy.

cc @arianvp @fpletz @flokli

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49534
