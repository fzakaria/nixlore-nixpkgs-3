From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build GHC 8.4.2 for android
Date: Wed, 09 May 2018 04:57:24 +0000
Message-ID: <40194.c387620069@nixpkgs.nixlore.dev>
In-Reply-To: <40194@nixpkgs.nixlore.dev>
References: <40194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40194#issuecomment-387620069
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@angerman Sort of. But my process was designed to exactly mimic `nix-build`. i.e. `nix-shell android.nix -A haskell.packages.integer-simple.ghc842.ghc --run 'configurePhase && buildPhase'`.

The nearest known good commit I can point you too is the revision that `ghcHEAD` is [currently based](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/ghc/head.nix#L76) on (ghc/ghc@e1d4140be4d2a1508015093b69e1ef53516e1eb6, which is ironically older than 8.4.2)
