From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimb: 3.1.0 -> 3.3.0
Date: Fri, 30 Nov 2018 16:41:22 +0000
Message-ID: <51232.rc237924215@nixpkgs.nixlore.dev>
In-Reply-To: <51232.patch.d57d4148f66e@nixpkgs.nixlore.dev>
References: <51232@nixpkgs.nixlore.dev> <51232.patch.d57d4148f66e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51232#discussion_r237924215
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/vimb/default.nix b/pkgs/applications/networking/browsers/vimb/default.nix
> @@ -1,18 +1,20 @@
> [...]
> +    rev = version;
> +    sha256 = "1qg18z2gnsli9qgrqfhqfrsi6g9mcgr90w8yab28nxrq4aha6brf";
>    };
>  
> -  nativeBuildInputs = [ pkgconfig ];
> -  buildInputs = [ makeWrapper gtk2 libsoup webkit gsettings-desktop-schemas ];
> +  nativeBuildInputs = [ makeWrapper pkgconfig ];
> +  buildInputs = [ gtk3 libsoup webkit gsettings-desktop-schemas ];

I just noticed the `makeWrapper`:
If you add `nativeBuildInputs = [ wrapGAppsHook ];` and `buildInputs = [ glib gnome3.gsettings_desktop_schemas ];` then you don't `makeWrapper` and the result 
is less fragile.
https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/instant-messengers/rambox/default.nix#L33
