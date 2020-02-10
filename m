From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluespec: init at unstable-2020.02.07
Date: Mon, 10 Feb 2020 00:19:32 +0000
Message-ID: <79468.rc376830855@nixpkgs.nixlore.dev>
In-Reply-To: <79468.rc376829238@nixpkgs.nixlore.dev>
References: <79468@nixpkgs.nixlore.dev> <79468.rc376829238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79468#discussion_r376830855
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/bluespec/default.nix b/pkgs/development/compilers/bluespec/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +
> +  # Compiling PreludeBSV fails with more recent GHC versions
> +  # > imperative statement (not BVI context)
> +  # https://github.com/B-Lang-org/bsc/issues/20#issuecomment-583724030
> +  ghcWithPackages = haskell.packages.ghc844.ghc.withPackages (g: (with g; [old-time regex-compat syb]));
> +in stdenv.mkDerivation rec {
> +  pname = "bluespec";
> +  version = "unstable-2020.02.09";

I proposed this to upstream already in https://github.com/B-Lang-org/bsc/issues/13.
