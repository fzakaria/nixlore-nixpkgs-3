From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: musl Haskell cross-build: <command line>: can't load .so/.DLL for: libgmp.so
Date: Mon, 18 Mar 2019 09:43:16 +0000
Message-ID: <57757.c473838139@nixpkgs.nixlore.dev>
In-Reply-To: <57757@nixpkgs.nixlore.dev>
References: <57757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57757#issuecomment-473838139
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @nomeata Have you seen https://github.com/nh2/static-haskell-nix ? That is designed to do exactly this.

I have! I got the impression that the support had already been merged into `nixpkgs`. I guess for making this official for `cachix` (which needs the binary in the main nixos cache) this is a prerequisite.

> Your specific issue with libgmp is fixed here in there, one of many overrides for static libraries.

~Is that fix acceptable for mainline nixpkgs? Or would it have to be changed to only apply when building for musl?~

Ah, that’s what `pkgsStatic` is for. Neat.

> or to port it to haskell.nix

`haskell.nix` seems to already be in a good shape when it comes to static builds.

Sorry, so far I am not using this commercially, just my hobby projects :-)
