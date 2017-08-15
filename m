From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Gnome 3.24
Date: Tue, 15 Aug 2017 20:52:56 +0000
Message-ID: <28053.rc133300502@nixpkgs.nixlore.dev>
In-Reply-To: <28053.rc132794745@nixpkgs.nixlore.dev>
References: <28053@nixpkgs.nixlore.dev> <28053.rc132794745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28053#discussion_r133300502
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/3.24/core/gdm/default.nix b/pkgs/desktops/gnome-3/3.24/core/gdm/default.nix
> @@ -18,17 +19,18 @@ stdenv.mkDerivation rec {
> [...]
> +  patches = [ #./xserver_path.patch  # segc
>                ./sessions_dir.patch
>                ./gdm-x-session_extra_args.patch
>                ./gdm-session-worker_xserver-path.patch
> -             # ./disable_x_access_control.patch ./no-dbus-launch.patch
> -             # ./libsystemd.patch
> +#              ./disable_x_access_control.patch
> +#	      ./no-dbus-launch.patch

AFAICT all patches I commented out are no longer needed. I'll remove the lines and the patch files as well?
