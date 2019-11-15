From: "complyue" <complyue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [haskell] locally built ghc still suffers from "libz.so" problem while prebuilt ghc overcame it already?
Date: Fri, 15 Nov 2019 05:10:28 +0000
Message-ID: <73443.c554214975@nixpkgs.nixlore.dev>
In-Reply-To: <73443@nixpkgs.nixlore.dev>
References: <73443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73443#issuecomment-554214975
X-GitHub-Login: complyue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have difficulty in understanding this statement:

> Consequently, Cabal won’t record any search paths for libz.so in the package description, which means that the package works fine inside of nix-shell, but once you leave the shell the shared object can no longer be found. 

does `Cabal` above mean cabal the library bundled as one of core libs in ghc?

I run both `cabal v2-build` and `stack build` inside a nix-shell, with their nix integration disabled, both succeeded with the pre-built ghc865, but failed at missing lib about "-lz" with a ghc865 I built locally with nix using an overlay like this:

https://github.com/complyue/hadui/blob/nix/nixpkgs-overlays/ghc865ife-overlay.nix

I've tested official sdist by replacing url&sha256 there, same result.

It can be reproduced with `cabal get websockets` FYI.
