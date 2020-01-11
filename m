From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ser2net: init at 4.1.1 (with gensio)
Date: Sat, 11 Jan 2020 15:35:14 +0000
Message-ID: <77502.rc365527406@nixpkgs.nixlore.dev>
In-Reply-To: <77502.patch.261d13fdb7c4@nixpkgs.nixlore.dev>
References: <77502@nixpkgs.nixlore.dev> <77502.patch.261d13fdb7c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77502#discussion_r365527406
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gensio/default.nix b/pkgs/development/libraries/gensio/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, lib, fetchurl }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "gensio";
> +  version = "1.3.3";
> +
> +  src = fetchurl {
> +    url = "https://downloads.sourceforge.net/sourceforge/ser2net/${pname}-${version}.tar.gz";

Consider using github repository: https://github.com/cminyard/gensio
