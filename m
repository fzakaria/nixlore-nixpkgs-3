From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: false overwrite of default cryptoModules
Date: Sun, 15 Oct 2017 19:42:57 +0000
Message-ID: <30446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30446
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here : 
https://github.com/NixOS/nixpkgs/blob/19997f01007efe3124219befaf6467c15521706e/nixos/modules/tasks/encrypted-devices.nix#L70

The cryptoModules get set to a list which is smaller than the default of `boot.initrd.luks.cryptoModules`. 

Also the example of the `keyFile` parameter is wrong. 
https://github.com/NixOS/nixpkgs/blob/19997f01007efe3124219befaf6467c15521706e/nixos/modules/tasks/encrypted-devices.nix#L39
it needs to be prefixed with `/mnt-root` like in the documentation explained.

proper example would be `example = "/mnt-root/root/.swapkey"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30446
