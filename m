From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: add gnome3.gnome-builder
Date: Mon, 01 Jan 2018 14:29:48 +0000
Message-ID: <33270.rc159156942@nixpkgs.nixlore.dev>
In-Reply-To: <33270.r86063361@nixpkgs.nixlore.dev>
References: <33270@nixpkgs.nixlore.dev> <33270.r86063361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33270#discussion_r159156942
X-GitHub-Login: jtojnar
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

https://wiki.gnome.org/Apps/Sysprof
