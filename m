From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] loadwatch: init at 1.1
Date: Sat, 09 Jun 2018 23:07:47 +0000
Message-ID: <41674.rc194240965@nixpkgs.nixlore.dev>
In-Reply-To: <41674.rc194086722@nixpkgs.nixlore.dev>
References: <41674@nixpkgs.nixlore.dev> <41674.rc194086722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41674#discussion_r194240965
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/loadwatch/default.nix b/pkgs/tools/system/loadwatch/default.nix
> @@ -0,0 +1,19 @@
> +{ stdenv, fetchurl, ... }:
> +
> +stdenv.mkDerivation {
> +  name = "loadwatch-1.1";
> +  src = fetchurl {
> +    url = "mirror://debian/pool/main/l/loadwatch/loadwatch_1.0+1.1alpha1.orig.tar.gz";

not surprising, since this package is from 1998-2000 according to the sources.
Do we really want to include an 18-20 yrs old unmaintained package?
