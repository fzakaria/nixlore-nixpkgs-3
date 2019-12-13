From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgpod: drop pygobject2
Date: Fri, 13 Dec 2019 03:17:47 +0000
Message-ID: <75555.rc357470484@nixpkgs.nixlore.dev>
In-Reply-To: <75555.rc357469997@nixpkgs.nixlore.dev>
References: <75555@nixpkgs.nixlore.dev> <75555.rc357469997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75555#discussion_r357470484
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgpod/default.nix b/pkgs/development/libraries/libgpod/default.nix
> @@ -23,7 +25,7 @@ in stdenv.mkDerivation rec {
>    dontStrip = true;
>  
>    propagatedBuildInputs = [ glib libxml2 sqlite zlib sg3_utils
> -    gdk-pixbuf taglib libimobiledevice python pygobject2 mutagen ];
> +    gdk-pixbuf taglib libimobiledevice  mutagen ];

A lot of which are in `Requires`, so they have to be propagated for pkg-config to work correct.
But indeed it's overlinking, and there's a patch for it https://src.fedoraproject.org/rpms/libgpod/blob/master/f/libgpod-0.8.2-pkgconfig_overlinking.patch. But given I don't maintain this package, it doesn't get this kind of improvement in the scope of the PR :smile:
