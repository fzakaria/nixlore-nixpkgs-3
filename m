From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fixed hostId on installation media
Date: Tue, 17 Nov 2015 10:43:28 +0000
Message-ID: <11085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11085
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This line: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/profiles/base.nix#L53 fixes the hostId when booting from the LiveCDs.

Should this be fixed statically or randomly generated? I thought the hostid should be unique across machines.

Also for the first time when setting up ZFS, I needed a unique hostId, so I had to use `networking.hostId = pkgs.lib.mkForce "insert host id"` in the `configuration.nix`. However this resulted in another problem where `nixos-rebuild switch` failed on the LiveCD.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11085
