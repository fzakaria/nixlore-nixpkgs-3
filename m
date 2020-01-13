From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/52] Staging next
Date: Mon, 13 Jan 2020 17:12:00 +0000
Message-ID: <77047.rc365922417@nixpkgs.nixlore.dev>
In-Reply-To: <77047.patch.4541012bdbcb@nixpkgs.nixlore.dev>
References: <77047@nixpkgs.nixlore.dev> <77047.patch.4541012bdbcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77047#discussion_r365922417
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glog/default.nix b/pkgs/development/libraries/glog/default.nix
> @@ -28,7 +28,9 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ cmake ];
>  
> -  cmakeFlags = [ "-DBUILD_SHARED_LIBS=ON" ];
> +  propagatedBuildInputs = [ gflags ];
> +
> +  cmakeFlags = [ "-DBUILD_SHARED_LIBS=${if static then "OFF" else "ON"}" ];

This merge is not correct, the static option was removed in [4541012](https://github.com/NixOS/nixpkgs/pull/77047/commits/4541012bdbcb5da522e056b75808fa5fa263fc23) which is part of this PR. `cmakeFlags` can be changed back and the `static` option can be removed.
