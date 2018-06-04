From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] at-spi2-atk, at-spi2-core, clutter-gtk, fribidi: updates, build with meson, adding updareScript
Date: Mon, 04 Jun 2018 07:42:20 +0000
Message-ID: <41365.rc192650269@nixpkgs.nixlore.dev>
In-Reply-To: <41365.patch.d4e524320760@nixpkgs.nixlore.dev>
References: <41365@nixpkgs.nixlore.dev> <41365.patch.d4e524320760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41365#discussion_r192650269
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/at-spi2-atk/default.nix b/pkgs/development/libraries/at-spi2-atk/default.nix
> @@ -1,24 +1,24 @@
> [...]
> -  moduleName   = "at-spi2-atk";
>    name = "${moduleName}-${versionMajor}.${versionMinor}";
> +  moduleName   = "at-spi2-atk";
> +  versionMajor = "2.26";
> +  versionMinor = "2";
>  
>    src = fetchurl {
>      url = "mirror://gnome/sources/${moduleName}/${versionMajor}/${name}.tar.xz";

It is better to use `stdenv.lib.versions.majorMinor version` so that the various update tools could update the single `version` attribute, see https://github.com/NixOS/nixpkgs/issues/36150.
