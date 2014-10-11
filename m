From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Generalize GHC to haskellCompiler in the Haskell infrastrucutre of Nix.
Date: Sat, 11 Oct 2014 22:06:52 +0000
Message-ID: <4476.c58766271@nixpkgs.nixlore.dev>
In-Reply-To: <4476@nixpkgs.nixlore.dev>
References: <4476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4476#issuecomment-58766271
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So you mean I should copy top-level/haskell-defaults.nix and top-level/haskell-packages.nix instead of changing them?
Once all parts of my changes are put together, the idea is to have all packages which are available with haskellPackages.xyz to also be in hastePackages.xyz.

I personally would prefer to avoid to replicate haskell-defaults.nix and haskell-packages.nix, but of course I can do so.
Its just that I wouldn't mind if I wouldn't have to go through merging the common parts of GHC, GHCJS and Haste again once they're integrated. I think it would actually be simpler to modify the Haskell build infrastructure when the integration of the different Haskell compilers would be aligned.
