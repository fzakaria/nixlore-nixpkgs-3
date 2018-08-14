From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] javacard-devkit: init at 2.2.2
Date: Tue, 14 Aug 2018 11:42:11 +0000
Message-ID: <44148.rc209919363@nixpkgs.nixlore.dev>
In-Reply-To: <44148.rc209915637@nixpkgs.nixlore.dev>
References: <44148@nixpkgs.nixlore.dev> <44148.rc209915637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44148#discussion_r209919363
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6787,6 +6787,8 @@ with pkgs;
>    oraclejdk10distro = packageType: _:
>        (callPackage ../development/compilers/oraclejdk/jdk10-linux.nix { inherit packageType; });
>  
> +  javacard-devkit = pkgsi686Linux.callPackage ../development/compilers/javacard-devkit { };

The devkit is available only for 32-bits linux, and includes a pre-compiled executable (`cref`)
