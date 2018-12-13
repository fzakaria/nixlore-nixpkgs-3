From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Spidermonkey cleanup
Date: Thu, 13 Dec 2018 14:21:39 +0000
Message-ID: <51942.rc241416236@nixpkgs.nixlore.dev>
In-Reply-To: <51942.patch.80de93f21bd7@nixpkgs.nixlore.dev>
References: <51942@nixpkgs.nixlore.dev> <51942.patch.80de93f21bd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51942#discussion_r241416236
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/gnome-shell-extensions/default.nix b/pkgs/desktops/gnome-3/core/gnome-shell-extensions/default.nix
> @@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
>    doCheck = true;
>  
>    nativeBuildInputs = [ meson ninja pkgconfig gettext glib ];
> -  buildInputs = [ spidermonkey_52 ];
> +  buildInputs = [ spidermonkey_60 ];

Only js52 is supported for running the tests: https://gitlab.gnome.org/GNOME/gnome-shell-extensions/blob/3.30.1/meson.build
