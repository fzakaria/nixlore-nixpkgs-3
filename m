From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] simgrid: 3.21 -> 3.22.2
Date: Mon, 13 May 2019 20:04:45 +0000
Message-ID: <61462.rc283513003@nixpkgs.nixlore.dev>
In-Reply-To: <61462.rc283463016@nixpkgs.nixlore.dev>
References: <61462@nixpkgs.nixlore.dev> <61462.rc283463016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61462#discussion_r283513003
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/simgrid/default.nix b/pkgs/applications/science/misc/simgrid/default.nix
> @@ -87,6 +86,7 @@ stdenv.mkDerivation rec {
>    checkPhase = ''
>      runHook preCheck
>  
> +    make tests -j $NIX_BUILD_CORES

`--output-on-failure` is enabled by default in our nixpkgs toolchain.
To disable a test you can add `-DCTEST_CUSTOM_TESTS_IGNORE=smpi-replay-multiple` to the `cmakeFlags`
