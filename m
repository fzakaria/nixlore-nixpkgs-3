From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Does setting cryptoModules in tasks/encrypted-devices.nix make sense?
Date: Thu, 14 Sep 2017 03:24:39 +0000
Message-ID: <29346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29346
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

While working on nixos/modules/tasks/encrypted-devices.nix I noticed, that it sets boot.initrd.cryptoModules

https://github.com/NixOS/nixpkgs/blob/a7637b37955f1beacfe6c0b153fb11e086bb4762/nixos/modules/tasks/encrypted-devices.nix#L63

But this value already has a sensible default, and I can only imagine, that a reduced set of algorithms will confuse a user, when they don't set their own value. Or is it just joined with the default set?

Should this line be removed?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29346
