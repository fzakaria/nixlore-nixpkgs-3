From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib: add toposort, nixos: use toposort for fileSystems to properly support bind and move mounts
Date: Tue, 23 Aug 2016 14:22:56 +0000
Message-ID: <11484.c241747442@nixpkgs.nixlore.dev>
In-Reply-To: <11484@nixpkgs.nixlore.dev>
References: <11484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11484#issuecomment-241747442
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that doing this in systemd sounds nicer (and would abolish need in #17822, too, because mount options would be used right from systemd), but I don't think we will have it anytime soon ~_^.

Doing this in builder may be an option if we want to reduce computations in Nix, but I think it's a good idea to try and optimize this first (we already have the code, after all). I'm not sure how can `genericClosure` help but it looks interesting! Unfortunately it's [not documented](https://github.com/NixOS/nix/issues/552) but the [source code](https://github.com/NixOS/nix/blob/master/src/libexpr/primops.cc#L284) helps.
