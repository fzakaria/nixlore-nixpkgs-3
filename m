From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixcw : init at 3.5.1
Date: Sat, 09 Jun 2018 15:38:40 +0000
Message-ID: <41747.rc194231287@nixpkgs.nixlore.dev>
In-Reply-To: <41747.patch.d2ea91a3db1d@nixpkgs.nixlore.dev>
References: <41747@nixpkgs.nixlore.dev> <41747.patch.d2ea91a3db1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41747#discussion_r194231287
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/unixcw/default.nix b/pkgs/applications/misc/unixcw/default.nix
> @@ -0,0 +1,36 @@
> +{stdenv, fetchurl, libpulseaudio, alsaLib , pkgconfig, qt5}:
> +stdenv.mkDerivation rec {
> +  name = "unixcw-${version}";
> +  version = "3.5.1";
> +  src = fetchurl {
> +    url = mirror://sourceforge/unixcw/unixcw_3.5.1.orig.tar.gz;

Please use ${version} in the URL so the package can be updated more easily.
