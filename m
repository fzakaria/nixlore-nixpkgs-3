From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gnome-mpv:_0.9_=E2=86=92_0.13?=
Date: Sun, 26 Nov 2017 01:30:49 +0000
Message-ID: <32058.rc153057725@nixpkgs.nixlore.dev>
In-Reply-To: <32058.rc153057530@nixpkgs.nixlore.dev>
References: <32058@nixpkgs.nixlore.dev> <32058.rc153057530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32058#discussion_r153057725
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/gnome-mpv/default.nix b/pkgs/applications/video/gnome-mpv/default.nix
> @@ -1,25 +1,30 @@
> [...]
> +    sha256 = "0ismh56k0alzplhpimzb2wlhj0bgqiw4hsqrz917vdgly1959ghg";
>    };
>  
> -  nativeBuildInputs = [ intltool pkgconfig wrapGAppsHook ];
> -  buildInputs = [ appstream-glib epoxy glib.dev gtk3 mpv ];
> -
> -  NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0";
> +  nativeBuildInputs = [ meson ninja appstream-glib gettext pkgconfig desktop_file_utils wrapGAppsHook ];

We want to always use `ninja` with `meson` – meson just generates build instructions for ninja. Though, in this case it might work without ninja because the package still supports autoconf.
