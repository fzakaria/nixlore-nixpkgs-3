From: "giorgiga" <giorgiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/snapper: create subvols automatically
Date: Sat, 26 Dec 2026 14:33:40 +0000
Message-ID: <368449.c8095453863@nixpkgs.nixlore.dev>
In-Reply-To: <368449@nixpkgs.nixlore.dev>
References: <368449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368449#issuecomment-8095453863
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226143340.Ht227VNzLxmaN8AShIt0kYV0ZWMeXhDLfH56zMzBouI@z>

Great catch on the symlink thing! (I wouldn't have thought to test if `btrfs subvolume show <symlink>` worked).

IDK how nixos handles this in general, but as an end-user I'd kinda wish to have clearer error messages that what the scripts prints?

eg. if the first `show` fails btrfs will just print `ERROR: Not a Btrfs subvolume: Invalid argument` and I would be left wondering what it's talking about.

Something like
```bash
if ! btrfs subvolume show . >/dev/null; then
  echo "$PWD is configured as a snapper SUBVOLUME but is not a btrfs subvolume." >&2
  exit 1
fi
```
would allow me to grasp the point immediately from the output of `journalctl -u whatever.service`.

What do you think?
