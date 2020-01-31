From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libarchive: link to zstd (split zstd output)
Date: Fri, 31 Jan 2020 10:03:56 +0000
Message-ID: <78910.rc373401011@nixpkgs.nixlore.dev>
In-Reply-To: <78910.rc373251104@nixpkgs.nixlore.dev>
References: <78910@nixpkgs.nixlore.dev> <78910.rc373251104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78910#discussion_r373401011
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9915,7 +9915,10 @@ in
>  
>    cmake_2_8 = callPackage ../development/tools/build-managers/cmake/2.8.nix { };
>  
> -  cmake = libsForQt5.callPackage ../development/tools/build-managers/cmake { };
> +  cmake = libsForQt5.callPackage ../development/tools/build-managers/cmake {
> +    # circular dependency
> +    libarchive = libarchive.override { zstd = null; };

Done. The CMake hash changing is a mass rebuild, though.
