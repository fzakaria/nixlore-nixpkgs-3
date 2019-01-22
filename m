From: "lippirk" <lippirk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build haddock-library with ghc863
Date: Tue, 22 Jan 2019 13:24:41 +0000
Message-ID: <54456.c456397825@nixpkgs.nixlore.dev>
In-Reply-To: <54456@nixpkgs.nixlore.dev>
References: <54456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54456#issuecomment-456397825
X-GitHub-Login: lippirk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so `nix-shell -p haskell.packages.ghc863.cabal-install` doesn't work either. The error is the same: `Encountered missing dependencies: base >=4.5 && <4.12`. I realised that this certainly makes sense ghc863 comes with `base-4.12.0.0`.

Overriding `cabal-install`, `cryptohash-sha256` and `resolv` with `doJailbreak` in turn leads me to different error messages, but it doesn't seem to be going anywhere (I have finally reached a compilation error). This cannot *possibly* be what I'm supposed to be doing.

What am I doing wrong? I feel `nix-shell -p haskell.packages.ghc863.cabal-install` should 'just work' but it doesn't (for me)
