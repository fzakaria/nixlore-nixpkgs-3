From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xfce.xfdesktop: appending bug fix
Date: Fri, 01 Dec 2017 21:26:24 +0000
Message-ID: <32204.rc154452376@nixpkgs.nixlore.dev>
In-Reply-To: <32204.patch.58b7c03527f8@nixpkgs.nixlore.dev>
References: <32204@nixpkgs.nixlore.dev> <32204.patch.58b7c03527f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32204#discussion_r154452376
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/xfce/core/xfdesktop.nix b/pkgs/desktops/xfce/core/xfdesktop.nix
> @@ -19,6 +19,13 @@ stdenv.mkDerivation rec {
>        libglade xfce4panel thunar exo garcon libnotify hicolor_icon_theme
>      ];
>  
> +  patches =
> +    [
> +      (fetchurl {

please use `fetchpatch` instead of `fetchurl`.
