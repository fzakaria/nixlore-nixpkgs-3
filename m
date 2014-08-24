From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: Unset `GHC_PACKAGE_PATH` after `$buildPhase`
Date: Sun, 24 Aug 2014 18:29:16 +0000
Message-ID: <3721.c53202311@nixpkgs.nixlore.dev>
In-Reply-To: <3721@nixpkgs.nixlore.dev>
References: <3721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3721#issuecomment-53202311
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know which is why I created this issue ;). From what I can tell, it does not break doctests. `ghc-mod` doctests passed even with GHC_PACKAGE_PATH unset BUT I don't know if it tries to call out to other packages. It may be that this is precisely the issue we're hitting during its spec tests at https://github.com/kazu-yamamoto/ghc-mod/issues/335 !

I also succesfully ran Haddock tests but those use the produced binary during buildPhase so I don't think GHC_PACKAGE_PATH makes an impact here, maybe except for cross-package documentation links which we currently don't test due to unrelated issues.

If it breaks things in general then it seems we'll have to toggle it on per-package basis.
