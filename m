From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: set buildInputs in nix-shell env
Date: Wed, 03 Jan 2018 01:22:14 +0000
Message-ID: <32821.c354918885@nixpkgs.nixlore.dev>
In-Reply-To: <32821@nixpkgs.nixlore.dev>
References: <32821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32821#issuecomment-354918885
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll fix this. The solution is a wrapped cabal install and a setup hook such that.

1. `NIX_CFLAGS` doesn't get the `-isystem`s and `-L`s
2. `NIX_CABAL_FOREIGN` gets the `--extra-*-dir`s instead

Then we *properly* specify all the deps exactly the same way in generic build and shell environments. In fact, we can use the setup hook with generic builder too.
