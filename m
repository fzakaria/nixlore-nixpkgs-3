From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 'nixos-rebuild (switch|boot)' doesn't name or date boot entries, or let you do so manually
Date: Sun, 22 Jan 2017 15:15:02 +0000
Message-ID: <22031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22031
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running `nixos-rebuild boot` or `nixos-rebuild switch`, it emits a new entry in the boot menu for the built configuration, but this entry is merely labeled "NixOS Generation #", with the # an incrementing integer. This means that when testing a number of configurations, it's very easy to end up with dozens of bootloader entries and no good way to tell which is which. At minimum, appending the date and time at which each one was built would be useful; what would be even better would be a way to append a name to a generation, either at build time or post hoc (e.g. `nixos-rename-generation "Known Good"`).

* System: 16.09.1512.6b28bd0 (Flounder)
* Nix version: nix-env (Nix) 1.11.6
* Nixpkgs version: 16.09.1512.6b28bd0

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22031
