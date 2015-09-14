From: "novaluke" <novaluke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using `buildTools = [ ghcjs ];` results in file permission error
Date: Mon, 14 Sep 2015 15:22:50 +0000
Message-ID: <9802.c140114632@nixpkgs.nixlore.dev>
In-Reply-To: <9802@nixpkgs.nixlore.dev>
References: <9802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9802#issuecomment-140114632
X-GitHub-Login: novaluke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After further digging it looks like the problem is in `ghcjs` being passed to `ghc.withPackages`.

`ghcjs` is a Haskell package according to `isHaskellPkg` ([here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/generic-builder.nix#L107)), and thus gets passed into`ghc.withPackages` in the definition of `ghcEnv` ([here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/generic-builder.nix#L123)). However, `ghcEnv` is only used when accessing the final Haskell derivation's `env` attribute, which was only used by `nix-shell`, not `nix-build`. This explains why those two commands were giving me different results.

I've tested overriding `ghcjs` so that it does not register as a Haskell package (I removed its `env` to trick `isHaskell`). This prevents `ghcjs` from being given to `ghc.withPackages` and solves the error that I was seeing (but is obviously not a good solution).
