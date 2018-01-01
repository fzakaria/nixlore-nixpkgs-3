From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: add gnome3.gnome-builder
Date: Mon, 01 Jan 2018 20:02:12 +0000
Message-ID: <33270.rc159162538@nixpkgs.nixlore.dev>
In-Reply-To: <33270.rc159156942@nixpkgs.nixlore.dev>
References: <33270@nixpkgs.nixlore.dev> <33270.rc159156942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33270#discussion_r159162538
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/profiling/sysprof/default.nix b/pkgs/development/tools/profiling/sysprof/default.nix
> @@ -1,21 +1,35 @@
> [...]
> -  buildInputs = [ gtk2 glib pango libglade ];
> +  mesonFlags = "-D systemdunitdir=lib/systemd/system";
> +  nativeBuildInputs = [ desktop_file_utils gettext itstool meson ninja pkgconfig shared_mime_info ];
> +  buildInputs = [ glib gtk3 libglade pango polkit systemd.dev systemd.lib ];
>  
>    meta = {
> -    homepage = http://sysprof.com/;
> +    homepage = https://git.gnome.org/browse/sysprof/;

Done
