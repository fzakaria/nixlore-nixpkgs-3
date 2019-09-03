From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bat: 0.11.0 -> 0.12.0
Date: Tue, 03 Sep 2019 21:12:36 +0000
Message-ID: <67868.rc320480703@nixpkgs.nixlore.dev>
In-Reply-To: <67868.patch.19387a02a253@nixpkgs.nixlore.dev>
References: <67868@nixpkgs.nixlore.dev> <67868.patch.19387a02a253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67868#discussion_r320480703
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bat/default.nix b/pkgs/tools/misc/bat/default.nix
> @@ -1,25 +1,27 @@
> [...]
>      fetchSubmodules = true;
>    };
>  
> -  cargoSha256 = "078n31c0isvxvna0s1m12xv4bkh15rb2nixfyg4c501mlkalb517";
> +  cargoSha256 = "0j9wxv21a91yfvbbvgn5ms5zi1aipj1k2g42mfdvvw2vsdzqagxz";
>  
> -  nativeBuildInputs = [ cmake pkgconfig zlib ];
> +  nativeBuildInputs = [ pkgconfig llvmPackages.libclang zlib ];

What's the reason for this change? The README still says you need `cmake`.
