From: "novaluke" <novaluke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using `buildTools = [ ghcjs ];` results in file permission error
Date: Wed, 30 Sep 2015 00:25:46 +0000
Message-ID: <9802.c144227737@nixpkgs.nixlore.dev>
In-Reply-To: <9802@nixpkgs.nixlore.dev>
References: <9802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9802#issuecomment-144227737
X-GitHub-Login: novaluke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Essentially what I wanted to create was a `nix-shell` environment where I had access to both `ghc` and `ghcjs`. This way I could compile both parts of my project without having to leave the shell and come back in to switch between `ghc`/`ghcjs`. Since the way `cabal2nix` sets up a `nix-shell` environment is to use the `env` attribute of a Haskell derivation I figured this is the recommended way, and stuck with that approach.

However, doing so passes _every_ Haskell dependency of the derivation to `ghcWithPackages`, including `ghcjs` itself. This then results in an error, which as you say is unsurprising. The fact that `ghcjs` is passed to `ghcWithPackages` does seem a little surprising, though.

I think ultimately the question boils down to "How can I have a `nix-shell` environment with access to both `ghc` and `ghcjs`?"
