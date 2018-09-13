From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix `config.allowAliases = false` evaluation
Date: Thu, 13 Sep 2018 08:04:02 +0000
Message-ID: <46593.rc217293521@nixpkgs.nixlore.dev>
In-Reply-To: <46593.patch.f91a79ecc86c@nixpkgs.nixlore.dev>
References: <46593@nixpkgs.nixlore.dev> <46593.patch.f91a79ecc86c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46593#discussion_r217293521
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18201,7 +18201,9 @@ with pkgs;
>  
>    qbittorrent = libsForQt5.callPackage ../applications/networking/p2p/qbittorrent { };
>  
> -  qcomicbook = libsForQt5.callPackage ../applications/graphics/qcomicbook { };
> +  qcomicbook = libsForQt5.callPackage ../applications/graphics/qcomicbook {
> +    poppler = libsForQt5.poppler;

This does not have any effect and can be removed. Because of  `qcomicbook = libsForQt5.callPackage ...`, `poppler` is already the qt5 variant.
