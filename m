From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add check phase to ninja setup hook
Date: Mon, 19 Nov 2018 22:13:10 +0000
Message-ID: <50527.rc234801641@nixpkgs.nixlore.dev>
In-Reply-To: <50527.rc234478878@nixpkgs.nixlore.dev>
References: <50527@nixpkgs.nixlore.dev> <50527.rc234478878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50527#discussion_r234801641
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cmark/default.nix b/pkgs/development/libraries/cmark/default.nix
> @@ -13,9 +13,9 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ cmake ];
>    doCheck = !stdenv.isDarwin;
> -  checkPhase = ''
> +  preCheck = ''
>      export LD_LIBRARY_PATH=$(readlink -f ./src)
> -    CTEST_OUTPUT_ON_FAILURE=1 make test
> +    export CTEST_OUTPUT_ON_FAILURE=1

Yes. Also maybe CTEST_PARALLEL_LEVEL?
