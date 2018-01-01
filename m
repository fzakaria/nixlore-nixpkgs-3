From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: add gnome3.gnome-builder
Date: Mon, 01 Jan 2018 11:16:16 +0000
Message-ID: <33270.rc159153598@nixpkgs.nixlore.dev>
In-Reply-To: <33270.rc159152626@nixpkgs.nixlore.dev>
References: <33270@nixpkgs.nixlore.dev> <33270.rc159152626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33270#discussion_r159153598
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/devtools/gnome-builder/default.nix b/pkgs/desktops/gnome-3/devtools/gnome-builder/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +in
> +stdenv.mkDerivation
> +{
> +  name = name;
> +  nativeBuildInputs = [ gettext meson ninja pkgconfig python3 wrapGAppsHook ];
> +  buildInputs = [ devhelp gspell gtk3 gtksourceview json_glib jsonrpc_glib libdazzle libgit2-glib libpeas libxml2 llvmPackages.clang llvmPackages.llvm pcre sysprof template_glib vala vte webkitgtk ];
> +
> +  propagatedUserEnvPkgs = [ gnome_themes_standard ];

adding the theme as simple `buildInput` did solve it. Apparently there are some hooks that fixup things..
