From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-haddock-ghc7.6.3-2.14.2 fails to install
Date: Tue, 15 Apr 2014 08:54:37 +0000
Message-ID: <2257.c40459147@nixpkgs.nixlore.dev>
In-Reply-To: <2257@nixpkgs.nixlore.dev>
References: <2257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2257#issuecomment-40459147
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, Haddock is tied to GHC to an extend that it's becoming doubtful whether distributing it as a separate package makes any sense at all.

I guess the problem you've run into is that you've tried to run `nix-env -i haddock` and then Nix picked the wrong version and failed to build, right?

If that's the case, then `nix-env -iA haskellPackages.haddock` should do the trick.
