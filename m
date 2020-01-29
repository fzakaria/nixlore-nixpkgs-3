From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell generic-builder: Fix package conf handling
Date: Wed, 29 Jan 2020 00:22:01 +0000
Message-ID: <78738.c579536417@nixpkgs.nixlore.dev>
In-Reply-To: <78738@nixpkgs.nixlore.dev>
References: <78738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78738#issuecomment-579536417
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Such that people can find this issue, here is the error message this fixes on macOS using GHC 8.8.1 (can occur during building or running):
```
dyld: Library not loaded: @rpath/libHShaskell-ide-engine-1.0.0.0-5EcNvjBz4sl3yA1Hn7NQQN-ghc8.8.1.dylib
  Referenced from: /Users/malo/.nix-profile/bin/hie-8.8.1
  Reason: no suitable image found.  Did find:
        /nix/store/gvdg0v5c0n8h0yi75w6k8gzn17wdr4q0-haskell-ide-engine-ghc881-970637fa13/lib/ghc-8.8.1/x86_64-osx-ghc-8.8.1/libHShaskell-ide-engine-1.0.0.0-5EcNvjBz4sl3yA1Hn7NQQN-ghc8.8.1.dylib: malformed mach-o: load commands size (33984) > 32768
```
