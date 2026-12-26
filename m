From: "PlutoniumByte" <PlutoniumByte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/snapper: create subvols automatically
Date: Sat, 26 Dec 2026 03:36:18 +0000
Message-ID: <368449.c8083639175@nixpkgs.nixlore.dev>
In-Reply-To: <368449@nixpkgs.nixlore.dev>
References: <368449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368449#issuecomment-8083639175
X-GitHub-Login: PlutoniumByte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226033618.55gPr0EjZviQ3PW4SuwxK3f45LCfLFf6lxx3NgWDOcA@z>

Two things I'd add to @giorgiga  oneshot sketch:

**`RequiresMountsFor`** on the unit instead of a `mountpoint` check in the script. Systemd then refuses to start the setup service if the `nofail` mount didn't come up, so `.snapshots` can never land on the root fs under an absent mount. A shell `mountpoint` check runs too late.
```nix
unitConfig.RequiresMountsFor = [ sub.SUBVOLUME ];
```
**Inode 256 as the btrfs test.** `mountpoint -q` rejects subvolumes that aren't separate mounts. `btrfs subvolume show` accepts any path inside a subvolume. A btrfs subvolume root always has inode 256:
```sh
[ "$(stat -f -c %T "$subvol")" = btrfs ] && [ "$(stat -c %i "$subvol")" = 256 ] || exit 0
```
plus `RemainAfterExit = true` (missing from the sketch) and skip creation if `.snapshots` already exists so user-set permissions/ACLs survive.

Minor: if `autoCreateSnapshots` is added as a module option, it has to be filtered out of the generated `/etc/snapper/configs/<name>` file.
