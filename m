From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghcjs-*: Expose the version of GHC used
Date: Sat, 29 Sep 2018 21:58:03 +0000
Message-ID: <47487.c425678164@nixpkgs.nixlore.dev>
In-Reply-To: <47487@nixpkgs.nixlore.dev>
References: <47487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47487#issuecomment-425678164
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Elvishjerricco so first I was thinking exactly what you are. (Indeed I like the way your ghcjs-ng uses `bootPkgs` and separates booting from normal cabal2nix derivation a lot better.) But then I remembered that GHCJS is *both* using that GHC's executable component to build itself, and linking its library component for the early compiler stages. So insofar that it inherits behavior from the GHC library, it's *not* a coincidence.

Eventually with butter GHCJS (or webasm ;)) we'll be better, but I don't think it's worth messing with the boot process to get separate GHC exe and GHC library derivation dependencies.
