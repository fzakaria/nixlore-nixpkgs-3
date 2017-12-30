From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtksourceview: run checks on Linux only
Date: Sat, 30 Dec 2017 01:32:12 +0000
Message-ID: <33135.rc159114468@nixpkgs.nixlore.dev>
In-Reply-To: <33135.patch.0004682e3663@nixpkgs.nixlore.dev>
References: <33135@nixpkgs.nixlore.dev> <33135.patch.0004682e3663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33135#discussion_r159114468
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/gtksourceview/default.nix b/pkgs/desktops/gnome-3/core/gtksourceview/default.nix
> @@ -14,17 +14,17 @@ stdenv.mkDerivation rec {
> [...]
>  
>    patches = [ ./nix_share_path.patch ];
>  
> -  doCheck = true;
> +  doCheck = stdenv.isLinux;
>    checkPhase = ''
>      export NO_AT_BRIDGE=1
>      xvfb-run -s '-screen 0 800x600x24' dbus-run-session \

Well, this check certainly won't run on Darwin. Nice catch!
