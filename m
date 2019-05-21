From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libglvnd, ocl-icd, vulkan-loader: Add /run/opengl-driver(-32) to RUNPATH.
Date: Tue, 21 May 2019 11:14:31 +0000
Message-ID: <60985.rc285972157@nixpkgs.nixlore.dev>
In-Reply-To: <60985.patch.1860e506e7f2@nixpkgs.nixlore.dev>
References: <60985@nixpkgs.nixlore.dev> <60985.patch.1860e506e7f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60985#discussion_r285972157
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vulkan-loader/default.nix b/pkgs/development/libraries/vulkan-loader/default.nix
> @@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
>      sha256 = "0zhrwj1gi90x2w8gaaaw5h4b969a8gfy244kn0drrplhhb1nqz3b";
>    };
>  
> -  nativeBuildInputs = [ pkgconfig ];
> +  nativeBuildInputs = [ pkgconfig patchelf ];

`patchelf` is included in `stdenv` for Linux by default so no need to add it here.
