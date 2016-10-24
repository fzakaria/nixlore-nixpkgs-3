From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.ati_drivers_x11: patch for kernel 4.7+
Date: Mon, 24 Oct 2016 00:57:48 +0000
Message-ID: <19810.rc84610360@nixpkgs.nixlore.dev>
In-Reply-To: <19810.patch.72d0b7d2fed5@nixpkgs.nixlore.dev>
References: <19810@nixpkgs.nixlore.dev> <19810.patch.72d0b7d2fed5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19810#discussion_r84610360
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ati-drivers/default.nix b/pkgs/os-specific/linux/ati-drivers/default.nix
> @@ -77,7 +77,10 @@ stdenv.mkDerivation rec {
>    ++ optionals ( kernel != null &&
>                   (builtins.compareVersions kernel.version "4.6") >= 0 )
>                 [ ./patches/kernel-4.6-get_user_pages.patch
> -                 ./patches/kernel-4.6-page_cache_release-put_page.patch ];
> +                 ./patches/kernel-4.6-page_cache_release-put_page.patch ]
> +  ++ optionals ( kernel != null &&
> +                 (builtins.compareVersions kernel.version "4.7") >= 0 )

Could we not use `versionAtLeast` and/or `versionOlder` instead? Seems cleaner
