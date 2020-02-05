From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/60] glibc: 2.27 -> 2.30 WIP
Date: Wed, 05 Feb 2020 11:53:00 +0000
Message-ID: <66528.c582372913@nixpkgs.nixlore.dev>
In-Reply-To: <66528@nixpkgs.nixlore.dev>
References: <66528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66528#issuecomment-582372913
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27

> I talked with a few people at FOSDEM how we could improve the situation with bootstrap files (e.g. by using stuff from a binary cache by default), but this is something we should take care of after the branchoff.

There seems to be some misunderstanding.  Bootstrap files *are* substituted from cache.nixos.org (if present); see e.g. log from `busybox` a couple posts above.
- The [regular Hydra job](https://hydra.nixos.org/job/nixpkgs/trunk/stdenvBootstrapTools.x86_64-linux.dist) as of now doesn't produce these as _separate_ files, so it's the same files but nested deeper in other /nix/store paths and can't be directly re-used. _Still, it's not difficult to `nix build $file` and then `nix-prefetch-url file://$file`_
- Users with different location of nix store can't use the official binary cache (the hash parts are changed), so it's good to have working fixed-output fetches for them to bootstrap from.  Hence tarballs.nixos.org
- These fetches also serve as backup in case the files got garbage-collected from the cache, though I suspect in our case that's just a theoretical possibility for now.

Maybe I forgot some point.  We certainly had at least one GitHub discussion about the (non-)utility of tarballs.nixos.org.
