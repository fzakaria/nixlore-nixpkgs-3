From: "3noch" <3noch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixops deployment builds "all-cabal-hashes" repository for callHackage on the remote machine
Date: Mon, 31 Oct 2016 16:06:59 +0000
Message-ID: <20012.c257337166@nixpkgs.nixlore.dev>
In-Reply-To: <20012@nixpkgs.nixlore.dev>
References: <20012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20012#issuecomment-257337166
X-GitHub-Login: 3noch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti: Ah I see your confusion. For Haskell, nix must build executable binaries but my host macOS machine _cannot_ be used to build anything Haskell-related if it needs to run on NixOS (because GHC is not able to cross-compile, at least not as it is in nixpkgs today). This is why things end up getting built on the remote server: it's the only server that nixops knows about that can properly build the binaries. I can get around this issue by first deploying to a NixOS VM locally. Then my host's (macOS) nix store will end up containing the closure for a NixOS build. I then deploy to the remote and the closure gets copied. But...when using `callHackage`, the closure is not 100% deterministic. So deploying to my NixOS VM first is _not_ enough to create the entire NixOS-compatible closure on my macOS host. So when I deploy to the remote server, nixops (sometimes) ends up needing to fulfill the all-cabal-hashes derivation (since it's not deterministic) and it decides, for some reason, that it cannot be done on my macOS host and must instead be done on the NixOS remote. But this is a domino effect that then requires my remote to re-evaluate all the cabal expressions, etc.

My main, primary, point is: all-cabal-hashes really does need to be deterministic to support edge cases like mine.
