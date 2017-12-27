From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] way-cooler: 0.6.2 -> 0.7.0
Date: Wed, 27 Dec 2017 07:49:57 +0000
Message-ID: <33044.rc158774995@nixpkgs.nixlore.dev>
In-Reply-To: <33044.rc158738975@nixpkgs.nixlore.dev>
References: <33044@nixpkgs.nixlore.dev> <33044.rc158738975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33044#discussion_r158774995
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/way-cooler/default.nix b/pkgs/applications/window-managers/way-cooler/default.nix
> @@ -9,65 +9,67 @@ let
>    fakegit = writeShellScriptBin "git" ''
>      echo ""
>    '';
> -  way-cooler = ((callPackage ./way-cooler.nix {}).way_cooler_0_6_2.override {
> +  lua = lua5_3.overrideAttrs (oldAttrs: rec {
> +    postFixup = ''
> +      ln -s $out/lib/liblua.so $out/lib/liblua5.3.so

@grahamc Fixed, thanks!
