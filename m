From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] system-config-printer: 1.5.11 -> 1.5.12
Date: Sat, 12 Oct 2019 18:28:18 +0000
Message-ID: <70931.rc334248616@nixpkgs.nixlore.dev>
In-Reply-To: <70931.rc334248606@nixpkgs.nixlore.dev>
References: <70931@nixpkgs.nixlore.dev> <70931.rc334248606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70931#discussion_r334248616
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/system-config-printer/default.nix b/pkgs/tools/misc/system-config-printer/default.nix
> @@ -54,20 +63,14 @@ stdenv.mkDerivation rec {
> [...]
>  
>        substituteInPlace $out/etc/udev/rules.d/70-printers.rules \
>          --replace "udev-configure-printer" "$out/etc/udev/udev-configure-printer"
>      '';
>  
>    meta = {
> -    homepage = http://cyberelk.net/tim/software/system-config-printer/;
> +    inherit (src.meta) homepage;

Cosmetically we could probably do `with stdenv.lib;` here as well.
