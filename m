From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glog: fix on darwin; provide gflags
Date: Sat, 11 Jan 2020 20:30:58 +0000
Message-ID: <77451.rc365540648@nixpkgs.nixlore.dev>
In-Reply-To: <77451.rc365486400@nixpkgs.nixlore.dev>
References: <77451@nixpkgs.nixlore.dev> <77451.rc365486400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77451#discussion_r365540648
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glog/default.nix b/pkgs/development/libraries/glog/default.nix
> @@ -20,9 +20,18 @@ stdenv.mkDerivation rec {
> [...]
> +
>    nativeBuildInputs = [ cmake ];
>  
> -  cmakeFlags = [ "-DBUILD_SHARED_LIBS=${if static then "OFF" else "ON"}" ];
> +  propagatedBuildInputs = [ gflags ];
> +
> +  cmakeFlags = [ "-DBUILD_SHARED_LIBS=${if static then "OFF" else "ON"}" ]
> +    ++ lib.optional stdenv.isDarwin "-DCMAKE_POLICY_DEFAULT_CMP0068=NEW";

CMake prints a warning about [this policy](https://cmake.org/cmake/help/latest/policy/CMP0068.html). Now that I think of it the old behavior is probably preferred in this case.
