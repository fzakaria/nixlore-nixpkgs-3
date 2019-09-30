From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: 3.47.1 -> 3.48.0
Date: Mon, 30 Sep 2019 13:41:26 +0000
Message-ID: <69837.rc329582588@nixpkgs.nixlore.dev>
In-Reply-To: <69837.patch.cf5befcfc21e@nixpkgs.nixlore.dev>
References: <69837@nixpkgs.nixlore.dev> <69837.patch.cf5befcfc21e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69837#discussion_r329582588
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/calibre/default.nix b/pkgs/applications/misc/calibre/default.nix
> @@ -1,16 +1,20 @@
> [...]
>  , imagemagick, libjpeg, fontconfig, podofo, qtbase, qmake, icu, sqlite
>  , unrarSupport ? false, chmlib, python2Packages, libusb1, libmtp
> -, xdg_utils, makeDesktopItem, wrapGAppsHook, removeReferencesTo, qt5
> +, xdg_utils, makeDesktopItem, removeReferencesTo
>  }:
>  
> +let
> +  pypkgs = python2Packages;

i would probably take `pythonPackages` as a parameter, and just set it explicitly in `all-packages.nix`. Would also make it a lot easier to override
