From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Grub configuration contains incorrect paths if the /nix directory is a bind mount
Date: Sun, 27 Dec 2026 23:40:17 +0000
Message-ID: <309912.c8133408560@nixpkgs.nixlore.dev>
In-Reply-To: <309912@nixpkgs.nixlore.dev>
References: <309912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309912#issuecomment-8133408560
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227234017.b2VUWaSx1Emwpa20p8cwCzG8c9gzET6hTyjXMcZ69Fk@z>

Reopening because the [GetFs](https://github.com/NixOS/nixpkgs/blob/41997d4/nixos/modules/system/boot/loader/grub/install-grub.pl#L133-L167) logic in `install-grub.pl` is indeed buggy.

My use case it that my NixOS mutable state is in `/nixos` whereas my nix store is in `/nix`, so I mount `[dev]/nixos` to `/` and `[dev]/nix` to `/nix`. In that situation `install-grub.pl` logic incorrectly concludes that `/nix` is at the root of the partition and attempts to boot on  `/store/*bzImage`, as in the op's case.

I did find the hack of setting
```nix
  boot.loader.grub.storePath = "/nix/nix/store";
```
but it just isn't the right thing to do to set this variable to a made up path. Grub has tools that correctly determine the location of any path:

```
$ sudo grub-probe --target=fs_uuid /nix
1d2b2188-60a4-44eb-9b32-f8ce3f970396
$ sudo grub-probe --target=fs /nix
ext2
$ sudo grub-mkrelpath /nix/store
/nix/store
```

We should invoke these tools from `install-grub.pl` but switching at this point is scary given the [ZFS/Btrfs logic](https://github.com/NixOS/nixpkgs/blob/41997d4/nixos/modules/system/boot/loader/grub/install-grub.pl#L182-L245) logic in the script is hard to test and obviously any mistake would render people's systems unbootable.
