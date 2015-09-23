From: "novaluke" <novaluke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bump ghcjs, ghcjs-boot, ghcjs-shims
Date: Wed, 23 Sep 2015 04:33:52 +0000
Message-ID: <10011.c142487444@nixpkgs.nixlore.dev>
In-Reply-To: <10011@nixpkgs.nixlore.dev>
References: <10011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10011#issuecomment-142487444
X-GitHub-Login: novaluke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @k0001!

> I will send some more pull-requests tomorrow making some of those upgrades, in particular for whatever is needed to properly build reflex-dom and all its dependencies.

I tried to get `reflex`/`reflex-dom` to work but I was unsuccessful and in the end fell back to using [ryantrinkle/try-reflex](https://github.com/ryantrinkle/try-reflex) instead. If I understand correctly this is because they are designed to work with the set of dependencies pinned by `ghcjs-boot` which are not in line with the package set in `nixpkgs`.

It looks like in order to have Nix fully support GHCJS we need to have some way for folks to use the same versions of packages in `ghc` as they do with `ghcjs`, including the versions (and their dependency graphs) pinned by `ghcjs-boot`. This would involve dozens of version changes over the default `ghc` packages, so until an automated solution is set up it may not be feasible to maintain that by hand, which might make it difficult to support `reflex`/`reflex-dom` at this point.

I've been meaning to open a separate issue for this but I haven't had time. I'll try to get to it in the next few days.
