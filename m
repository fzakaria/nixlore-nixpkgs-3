From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Spidermonkey cleanup
Date: Thu, 13 Dec 2018 15:34:00 +0000
Message-ID: <51942.rc241446058@nixpkgs.nixlore.dev>
In-Reply-To: <51942.rc241441642@nixpkgs.nixlore.dev>
References: <51942@nixpkgs.nixlore.dev> <51942.rc241441642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51942#discussion_r241446058
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/gnome-shell-extensions/default.nix b/pkgs/desktops/gnome-3/core/gnome-shell-extensions/default.nix
> @@ -27,6 +27,8 @@ stdenv.mkDerivation rec {
>    doCheck = true;
>  
>    nativeBuildInputs = [ meson ninja pkgconfig gettext glib ];
> +  # 52 is required for tests
> +  # https://gitlab.gnome.org/GNOME/gnome-shell-extensions/blob/3.30.1/meson.build#L25
>    buildInputs = [ spidermonkey_52 ];

That would work. I was about to do it, but wondered if it would get picked up since it's detected in the main meson.build file, should've just done it :)
