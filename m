From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add support for Brother MFC-L2700DN
Date: Tue, 09 May 2017 19:30:55 +0000
Message-ID: <25654.rc115581268@nixpkgs.nixlore.dev>
In-Reply-To: <25654.patch.6fdcc7f5b43b@nixpkgs.nixlore.dev>
References: <25654@nixpkgs.nixlore.dev> <25654.patch.6fdcc7f5b43b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25654#discussion_r115581268
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/mfcl2700dncupswrapper/default.nix b/pkgs/misc/cups/drivers/mfcl2700dncupswrapper/default.nix
> @@ -0,0 +1,44 @@
> +{ coreutils, dpkg, fetchurl, gnugrep, gnused, makeWrapper, mfcl2700dnlpr, perl, stdenv }:
> +
> +stdenv.mkDerivation rec {
> +  name = "mfcl2700dncupswrapper-${meta.version}";
> +
> +  src = fetchurl {
> +    url = "http://download.brother.com/welcome/dlf102086/${name}.i386.deb";

Is there also an 64-bit package available?
