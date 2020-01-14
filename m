From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/52] Staging next
Date: Tue, 14 Jan 2020 15:00:28 +0000
Message-ID: <77047.rc366387350@nixpkgs.nixlore.dev>
In-Reply-To: <77047.rc365922417@nixpkgs.nixlore.dev>
References: <77047@nixpkgs.nixlore.dev> <77047.rc365922417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77047#discussion_r366387350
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

#77682
