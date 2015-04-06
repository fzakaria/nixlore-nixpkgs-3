From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellngPackages.idris standard libraries are missing from the derivation
Date: Mon, 06 Apr 2015 00:34:01 +0000
Message-ID: <7014.c89873857@nixpkgs.nixlore.dev>
In-Reply-To: <7014@nixpkgs.nixlore.dev>
References: <7014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7014#issuecomment-89873857
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know the problem though: for some reason the Haskell/Cabal + Nix build doesn't copy across the library directories which are meant to go into `share/x86_64-linux-ghc-7.8.4/idris-0.9.17`. Some directories do get copied over, such as `idrisdoc` and `rts`. It's just not the libraries.

:crying_cat_face:
