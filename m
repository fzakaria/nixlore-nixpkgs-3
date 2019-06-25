From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plata-theme: 0.8.3 -> 0.8.6
Date: Tue, 25 Jun 2019 19:29:23 +0000
Message-ID: <63739.rc297356486@nixpkgs.nixlore.dev>
In-Reply-To: <63739.rc297234352@nixpkgs.nixlore.dev>
References: <63739@nixpkgs.nixlore.dev> <63739.rc297234352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63739#discussion_r297356486
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/plata/default.nix b/pkgs/data/themes/plata/default.nix
> @@ -38,8 +40,9 @@ stdenv.mkDerivation rec {
> [...]
>      libxml2
> -    gnome2.glib.dev
> +    glib.dev
>    ]
> +  ++ stdenv.lib.optionals mateSupport [ gtk3 marco ]
>    ++ stdenv.lib.optional telegramSupport zip;
>  
>    buildInputs = [

I'm not sure; this was copied from `adapta-gtk-theme` which this descends from. I assume the theme has a runtime dependency on `gtk-engine-murrine` (at least for gtk2), and it does specify such in its gtk-2.0 rc files.
