From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Make less known wayland compositors usable
Date: Tue, 05 Dec 2017 11:18:10 +0000
Message-ID: <32285.rc154915242@nixpkgs.nixlore.dev>
In-Reply-To: <32285.rc154754451@nixpkgs.nixlore.dev>
References: <32285@nixpkgs.nixlore.dev> <32285.rc154754451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32285#discussion_r154915242
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/orbment/default.nix b/pkgs/applications/window-managers/orbment/default.nix
> @@ -1,9 +1,15 @@
> [...]
>  , wlc, dbus_libs, wayland, libxkbcommon, pixman, libinput, udev, zlib, libpng
>  , libdrm, libX11
> +, westonLite
>  }:
>  
> -stdenv.mkDerivation rec {
> +let
> +  callPackage =  newScope self;

@FRidh Fixed, thanks!
