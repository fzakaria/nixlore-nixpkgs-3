From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ser2net: init at 4.1.1 (with gensio)
Date: Sat, 11 Jan 2020 15:35:31 +0000
Message-ID: <77502.rc365527423@nixpkgs.nixlore.dev>
In-Reply-To: <77502.patch.9858a329e7ae@nixpkgs.nixlore.dev>
References: <77502@nixpkgs.nixlore.dev> <77502.patch.9858a329e7ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77502#discussion_r365527423
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ser2net/default.nix b/pkgs/servers/ser2net/default.nix
> @@ -0,0 +1,21 @@
> +{ stdenv, lib, fetchurl, gensio, libyaml }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "ser2net";
> +  version = "4.1.1";
> +
> +  src = fetchurl {
> +    url = "https://downloads.sourceforge.net/sourceforge/ser2net/${pname}-${version}.tar.gz";

Consider using github repository: https://github.com/cminyard/ser2net
