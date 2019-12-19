From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos/haskell: Added option to the haskell mkDerivation to build quickjump index
Date: Thu, 19 Dec 2019 12:55:21 +0000
Message-ID: <75939.c567478197@nixpkgs.nixlore.dev>
In-Reply-To: <75939@nixpkgs.nixlore.dev>
References: <75939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75939#issuecomment-567478197
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mgttlinger Thanks for this new feature.  This will definitely come in handy.

Can you rebase this on the `haskell-updates` branch instead of `master`?

-------------------------------------------------------------------------

I think this looks good, but I am somewhat worried about turning it on for all packages.  I have a hazy memory that I've seen quickjump indexes turned off because of some problem with `haddock`.  (Although this could totally be untrue.)

Could you try to build all of our non-broken Haskell packages and see if you can find any that break?  I have a script [here](https://github.com/cdepillabout/nix-reverse-deps-of-haskell-package) that can be used to build the reverse dependencies of any package.  You should be able to easily(?) adapt this script to try to build all the non-broken Haskell packages.

If nothing breaks, then I'd be okay with merging this as-is.

Alternatively, you could set it to `false` for now.

Maybe @peti is willing to create a build on hydra for this branch and see what (if anything) breaks?
