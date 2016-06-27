From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.semigroups missing build dependencies
Date: Mon, 27 Jun 2016 14:47:50 +0000
Message-ID: <16542.c228767922@nixpkgs.nixlore.dev>
In-Reply-To: <16542@nixpkgs.nixlore.dev>
References: <16542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16542#issuecomment-228767922
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we need to update all the configure-ghc-7._._.nix files to manually add the dependencies back in?

Yes.

The alternative is to use build expressions that have been generated specifically for the target platform, i.e. `haskell.packages.ghc7103.callHackage "semigroups" "0.18.2" {}` would give you a version of `semigroups` that's aware of the requirements of GHC 7.x. I'm not sure whether that works for ghcjs, too, but I think it should.
