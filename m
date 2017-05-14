From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No ipfs repo found after nixos-rebuild
Date: Sun, 14 May 2017 11:19:14 +0000
Message-ID: <25759.c301305599@nixpkgs.nixlore.dev>
In-Reply-To: <25759@nixpkgs.nixlore.dev>
References: <25759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25759#issuecomment-301305599
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the ipfs service before ignored the `dataDir` option, it would always get set to `~/.ipfs` which is the default, with the home directory for the `ipfs` user being `/var/lib/ipfs` by default, this resolves to `/var/lib/ipfs/.ipfs`.

We should probably note this somewhere that the data needs to be moved to the correct location when updating.

    mv /var/lib/ipfs/.ipfs/* /var/lib/ipfs && rmdir /var/lib/ipfs/.ipfs

should do.

Edit: Or as @mguentner said, just set `dataDir` to the old directory.
