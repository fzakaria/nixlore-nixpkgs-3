From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] enlightenment.efl: 1.22.5 -> 1.23.1
Date: Mon, 28 Oct 2019 16:50:56 +0000
Message-ID: <72027.rc339675972@nixpkgs.nixlore.dev>
In-Reply-To: <72027.rc339658377@nixpkgs.nixlore.dev>
References: <72027@nixpkgs.nixlore.dev> <72027.rc339658377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72027#discussion_r339675972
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

They default to true. See https://git.enlightenment.org/core/efl.git/tree/meson_options.txt
