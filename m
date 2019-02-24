From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkg-config: enable check
Date: Sun, 24 Feb 2019 20:43:21 +0000
Message-ID: <56315.rc259639196@nixpkgs.nixlore.dev>
In-Reply-To: <56315.patch.215803ae20f9@nixpkgs.nixlore.dev>
References: <56315@nixpkgs.nixlore.dev> <56315.patch.215803ae20f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56315#discussion_r259639196
X-GitHub-Login: bhipple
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

Leaving the `version` attribute in the derivation saves one line for users who are going to override it in an overlay, since they don't need to update the `name` attribute as well.
