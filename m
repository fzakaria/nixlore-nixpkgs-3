From: "xbreak" <xbreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cfitsio: 3.430 -> 3.450
Date: Sun, 12 May 2019 11:18:31 +0000
Message-ID: <61242.rc283132048@nixpkgs.nixlore.dev>
In-Reply-To: <61242.rc283126234@nixpkgs.nixlore.dev>
References: <61242@nixpkgs.nixlore.dev> <61242.rc283126234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61242#discussion_r283132048
X-GitHub-Login: xbreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cfitsio/default.nix b/pkgs/development/libraries/cfitsio/default.nix
> @@ -1,19 +1,32 @@
> -{ fetchurl, stdenv }:
> +{ fetchurl, stdenv
>  
> - stdenv.mkDerivation {
> -  name = "cfitsio-3.430";
> +# Optional dependencies
> +, bzip2 ? null }:

Ok!
