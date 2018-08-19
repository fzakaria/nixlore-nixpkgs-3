From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] xorg: allow overriding via overrideScope'
Date: Sun, 19 Aug 2018 14:31:23 +0000
Message-ID: <45328.rc211104973@nixpkgs.nixlore.dev>
In-Reply-To: <45328.patch.fb9604c4b7aa@nixpkgs.nixlore.dev>
References: <45328@nixpkgs.nixlore.dev> <45328.patch.fb9604c4b7aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45328#discussion_r211104973
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/default.nix b/pkgs/servers/x11/xorg/default.nix
> @@ -1,2771 +1,2994 @@
> [...]
>  
> -  libxcb = (mkDerivation "libxcb" {
> +  libxcb = callPackage ({ stdenv, libxslt, libpthreadstubs, python, libXau, xcbproto, libXdmcp }: stdenv.mkDerivation {
>      name = "libxcb-1.12";
>      builder = ./builder.sh;
>      src = fetchurl {
>        url = http://xcb.freedesktop.org/dist/libxcb-1.12.tar.bz2;
>        sha256 =

I believe this (`xeyes`) is the only rebuild in this PR.
