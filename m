From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] javacard-devkit: init at 2.2.2
Date: Tue, 14 Aug 2018 12:14:26 +0000
Message-ID: <44148.rc209927349@nixpkgs.nixlore.dev>
In-Reply-To: <44148.rc209915637@nixpkgs.nixlore.dev>
References: <44148@nixpkgs.nixlore.dev> <44148.rc209915637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44148#discussion_r209927349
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

The devkit does work on 64-bit linux, but requires 32-bit libraries, that are defined by `pkgsi686Linux` :) That said, you're right, I had mis-set `meta.platforms`! This should be fixed with latest push :)
