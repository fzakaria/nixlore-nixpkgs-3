From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtk-doc: build with meson, etc
Date: Thu, 16 May 2019 19:01:20 +0000
Message-ID: <61598.rc284853563@nixpkgs.nixlore.dev>
In-Reply-To: <61598.patch.0e2768050a7f@nixpkgs.nixlore.dev>
References: <61598@nixpkgs.nixlore.dev> <61598.patch.0e2768050a7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61598#discussion_r284853563
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/documentation/gtk-doc/default.nix b/pkgs/development/tools/documentation/gtk-doc/default.nix
> @@ -1,15 +1,28 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "gtk-doc";
>    version = "1.30";
>  
> -  src = fetchurl {
> -    url = "mirror://gnome/sources/${pname}/${stdenv.lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
> -    sha256 = "17h6nwhis66z4dxjrc833wvfl6pqjp81yfx3fq6x7k1qp2749xm4";
> +  src = fetchFromGitLab {

Some reason the `meson.build` aren't dist by gnome?
