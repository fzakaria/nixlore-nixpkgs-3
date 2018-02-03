From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] AntTweakBar: init at 1.16
Date: Sat, 03 Feb 2018 08:17:48 +0000
Message-ID: <34540.rc165808615@nixpkgs.nixlore.dev>
In-Reply-To: <34540.rc165790060@nixpkgs.nixlore.dev>
References: <34540@nixpkgs.nixlore.dev> <34540.rc165790060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34540#discussion_r165808615
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/AntTweakBar/default.nix b/pkgs/development/libraries/AntTweakBar/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  name = "AntTweakBar-1.16";
> +
> +  buildInputs = [ unzip xlibs.libX11 mesa ];
> +
> +  src = fetchurl {
> +    url = "https://vorboss.dl.sourceforge.net/project/anttweakbar/AntTweakBar_116.zip";

Oh well, the most fun case is with some tarballs where you can have a completely different name (but the same hash) and it will fetch from hash-addressed `tarballs.nixos.org`…
