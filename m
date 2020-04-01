From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: Make the default package more sane [v3]
Date: Wed, 01 Apr 2020 15:00:34 +0000
Message-ID: <83896.rc401683720@nixpkgs.nixlore.dev>
In-Reply-To: <83896.patch.a2099156eca9@nixpkgs.nixlore.dev>
References: <83896@nixpkgs.nixlore.dev> <83896.patch.a2099156eca9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83896#discussion_r401683720
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9371,86 +9371,15 @@ in
> [...]
> -
> -  php74Packages = recurseIntoAttrs (callPackage ./php-packages.nix {
> -    php = php74;
> -  });
> -
> -  phpPackages-unit = php74Packages-unit;
>  
> -  php72Packages-unit = recurseIntoAttrs (callPackage ./php-packages.nix {

I very much approve inlining all these into the only derivations that use it, but we still need to add the attributes to `pkgs/top-level/aliases.nix` with a throw explaining they were inlined, and how to obtain a similarily-configured PHP.
