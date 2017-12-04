From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Make less known wayland compositors usable
Date: Mon, 04 Dec 2017 19:42:33 +0000
Message-ID: <32285.rc154754451@nixpkgs.nixlore.dev>
In-Reply-To: <32285.patch.a23b2ed704f6@nixpkgs.nixlore.dev>
References: <32285@nixpkgs.nixlore.dev> <32285.patch.a23b2ed704f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32285#discussion_r154754451
X-GitHub-Login: FRidh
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

why not pass in `callPackage` instead?
