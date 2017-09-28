From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] guile-gnome: fix build by building gwrap with guile-2.0
Date: Thu, 28 Sep 2017 12:13:18 +0000
Message-ID: <29836.rc141600042@nixpkgs.nixlore.dev>
In-Reply-To: <29836.patch.e805f6f65fd9@nixpkgs.nixlore.dev>
References: <29836@nixpkgs.nixlore.dev> <29836.patch.e805f6f65fd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29836#discussion_r141600042
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-gnome/default.nix b/pkgs/development/guile-modules/guile-gnome/default.nix
> @@ -1,58 +1,41 @@
> [...]
> +    autoconf automake texinfo guile gwrap pkgconfig gconf glib gnome_vfs gtk2
> +    libglade libgnome libgnomecanvas libgnomeui pango guile-cairo
>    ] ++ stdenv.lib.optional doCheck guile-lib;
>  
> -  preConfigure = ''
> -      ./autogen.sh
> -  '';
> +  preConfigure = "./autogen.sh";

1. Multiline strings are preferred for scripts, even for single line ones.
2. `autoreconfHook` is generally preferred to `./autogen.sh`.
3. This package builds even without autoreconf.

Could you also add `GUILE_AUTO_COMPILE = 0;` to silence warnings?
