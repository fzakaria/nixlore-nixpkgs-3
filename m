From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] enlightenment.efl: 1.22.5 -> 1.23.1
Date: Mon, 28 Oct 2019 17:10:39 +0000
Message-ID: <72027.rc339686276@nixpkgs.nixlore.dev>
In-Reply-To: <72027.rc339658377@nixpkgs.nixlore.dev>
References: <72027@nixpkgs.nixlore.dev> <72027.rc339658377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72027#discussion_r339686276
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/enlightenment/efl.nix b/pkgs/desktops/enlightenment/efl.nix
> @@ -90,30 +94,25 @@ stdenv.mkDerivation rec {
> [...]
> -    "--enable-image-loader-webp"
> -    "--enable-harfbuzz"
> -    "--enable-xine"
> -    "--enable-fb"
> -    "--disable-tslib"
> -    "--with-systemdunitdir=$out/systemd/user"
> -    "ac_ct_CXX=foo"
> +  mesonFlags = [

[`meson-options.txt`](https://git.enlightenment.org/core/efl.git/tree/meson_options.txt) does not mention ` --enable-elput` and `--enable-multisense`. According to raster (on IRC) they do not exist anymore and  they are on by default, or they are implied by some other config option.
