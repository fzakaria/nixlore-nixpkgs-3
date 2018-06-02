From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] at-spi2-atk, at-spi2-core, clutter-gtk, fribidi: updates, build with meson, adding updareScript
Date: Sat, 02 Jun 2018 03:39:01 +0000
Message-ID: <41365.rc192548334@nixpkgs.nixlore.dev>
In-Reply-To: <41365.patch.1d84ebc32519@nixpkgs.nixlore.dev>
References: <41365@nixpkgs.nixlore.dev> <41365.patch.1d84ebc32519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41365#discussion_r192548334
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fribidi/default.nix b/pkgs/development/libraries/fribidi/default.nix
> @@ -2,15 +2,16 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "fribidi";
>      repo = "fribidi";
> -    rev = version;
> -    sha256 = "10q5jfch5qzrj2w4fbkr086ank66plx8hp7ra9a01irj80pbk96d";
> +    rev = "v${version}";
> +    sha256 = "02483nscxc695j9b92clcdf0xb7xkfjry09kqdkkhkzl3vdcj039";

Maybe try fetchurl with `"https://github.com/fribidi/fribidi/releases/download/v${version}/${name}.tar.bz2"`, it should have the manpage bundled.
