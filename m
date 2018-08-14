From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] javacard-devkit: init at 2.2.2
Date: Tue, 14 Aug 2018 11:59:08 +0000
Message-ID: <44148.rc209923461@nixpkgs.nixlore.dev>
In-Reply-To: <44148.rc209915637@nixpkgs.nixlore.dev>
References: <44148@nixpkgs.nixlore.dev> <44148.rc209915637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44148#discussion_r209923461
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6787,6 +6787,8 @@ with pkgs;
>    oraclejdk10distro = packageType: _:
>        (callPackage ../development/compilers/oraclejdk/jdk10-linux.nix { inherit packageType; });
>  
> +  javacard-devkit = pkgsi686Linux.callPackage ../development/compilers/javacard-devkit { };

Why is `pkgsi686Linux` used in stead of `meta.platforms`? Does it have something to do with cross compiling?
