From: "giorgiga" <giorgiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/snapper: create subvols automatically
Date: Sat, 26 Dec 2026 15:19:46 +0000
Message-ID: <368449.c8096402008@nixpkgs.nixlore.dev>
In-Reply-To: <368449@nixpkgs.nixlore.dev>
References: <368449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368449#issuecomment-8096402008
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226151946.RPocGKoBWtLFC57fXJqm21UEA1uXLK4NoP8usKEFvSg@z>

@PlutoniumByte

`RequireMount` doesn't replace a check in the script: `RequireMount` adds `Wants~ and `After` for any mounts in the required path (ie. it starts any such mounts before the service) - it doesn't fail the service if a path isn't a subvolume.

Still, it could make sense to add it... I'm not saying it doesn't :)

In general, nixpkgs' services don't use `RequireMount` (or `AssertPathIs*`): `grep -r RequireMount <nixpkgs-worktree>` returns zero matches... IDK if it's a deliberate choice or an accident.

---

As for the "Inode 256" thing, I'm not sure to follow: `btrfs subvolume show <somepath>` does error out if `somepath` isn't a subvolume (maybe the behavior changed at some point? I'm on btrfs-progs v7.1)
