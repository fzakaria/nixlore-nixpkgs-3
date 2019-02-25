From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkg-config: enable check
Date: Mon, 25 Feb 2019 11:03:46 +0000
Message-ID: <56315.rc259774856@nixpkgs.nixlore.dev>
In-Reply-To: <56315.rc259639196@nixpkgs.nixlore.dev>
References: <56315@nixpkgs.nixlore.dev> <56315.rc259639196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56315#discussion_r259774856
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/pkg-config/default.nix b/pkgs/development/tools/misc/pkg-config/default.nix
> @@ -1,9 +1,10 @@
> [...]
> +{ stdenv, fetchurl, libiconv, vanilla ? false }:
>  
>  with stdenv.lib;
>  
>  stdenv.mkDerivation rec {
> -  name = "pkg-config-0.29.2";
> +  name = "pkg-config-${version}";
> +  version = "0.29.2";

yes, we can
