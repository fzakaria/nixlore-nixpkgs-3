From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ibus-kkc engine support
Date: Sun, 11 Feb 2018 07:47:47 +0000
Message-ID: <34416.rc167424052@nixpkgs.nixlore.dev>
In-Reply-To: <34416.patch.8a094b344fc5@nixpkgs.nixlore.dev>
References: <34416@nixpkgs.nixlore.dev> <34416.patch.8a094b344fc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34416#discussion_r167424052
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/libkkc-data/default.nix b/pkgs/data/misc/libkkc-data/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, fetchurl, pythonPackages }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "libkkc-data";
> +  version = "0.2.7";
> +  name = "${pname}-${version}";
> +  libkkc_version = "0.3.5";

This attribute can go in a `let ... in` expression
