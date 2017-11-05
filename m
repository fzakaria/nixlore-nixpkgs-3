From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc: Refactor treatment of configure flags
Date: Sun, 05 Nov 2017 18:54:18 +0000
Message-ID: <31292.rc148966754@nixpkgs.nixlore.dev>
In-Reply-To: <31292.patch.ab77a6bb1e7d@nixpkgs.nixlore.dev>
References: <31292@nixpkgs.nixlore.dev> <31292.patch.ab77a6bb1e7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31292#discussion_r148966754
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/6/default.nix b/pkgs/development/compilers/gcc/6/default.nix
> @@ -339,68 +323,96 @@ stdenv.mkDerivation ({
> [...]
> +
> +    optional (targetPlatform != hostPlatform) crossConfigureFlags ++
> +    optional (!bootstrap) "--disable-bootstrap" ++
> +    optionals (targetPlatform == hostPlatform) (mkPlatformFlags stdenv.targetPlatform) ++
> +    [
> +      "CC_FOR_BUILD=${buildPackages.stdenv.cc.prefix}gcc"
> +      "CXX_FOR_BUILD=${buildPackages.stdenv.cc.prefix}g++"
> +    ] ++

Whoops, this shouldn't be in this commit.
