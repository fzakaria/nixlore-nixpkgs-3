From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Wed, 30 Jun 2021 12:00:44 +0000
Message-ID: <43795.c871342042@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-871342042
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @nh2 what's the status after ZuriHac? I'd really like to use this for [cachix/cachix#374](https://github.com/cachix/cachix/issues/374)

@domenkozar Currently in nixpkgs `nixos-21.05` (and I suspect `master` too), trying to build a musl-enabled GHC segfaults. So there isn't currently a working `ghc` in `pkgsMusl`. We looked into the issue on ZuriHac but have not figured it out yet.

We probably have to bisect on nixpkgs what broke the `pkgsMusl` GHCs in order to get further.
