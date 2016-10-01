From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpp_ethereum: 1.2.9 -> 1.3.0
Date: Sat, 01 Oct 2016 17:44:49 +0000
Message-ID: <19009.rc81454824@nixpkgs.nixlore.dev>
In-Reply-To: <19009.rc81446528@nixpkgs.nixlore.dev>
References: <19009@nixpkgs.nixlore.dev> <19009.rc81446528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19009#discussion_r81454824
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cpp-ethereum/default.nix b/pkgs/applications/misc/cpp-ethereum/default.nix
> @@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
>      sha256 = "1fxgpqhmjhpv0zzs1m3yf9h8mh25dqpa7pmcfy7f9qiqpfdr4zq9";
>    };
>  
> -  cmakeFlags = with stdenv.lib; concatStringsSep " " ([ "-DCMAKE_BUILD_TYPE=Release" ] ++ extraCmakeFlags);
> +  cmakeFlags = [ "-DCMAKE_BUILD_TYPE=Release" extraCmakeFlags ];

I see... `CMAKE_BUILD_TYPE=Release` is [default in Nixpkgs](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/build-managers/cmake/setup-hook.sh#L52), unless you use a [custom `configurePhase`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/build-managers/cmake/setup-hook.sh#L61-L64).
