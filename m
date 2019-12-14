From: "dirkx" <dirkx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Set of redwax modules (modular/federated PKI Tooling)
Date: Sat, 14 Dec 2019 16:25:43 +0000
Message-ID: <75620.rc357926180@nixpkgs.nixlore.dev>
In-Reply-To: <75620.rc357892997@nixpkgs.nixlore.dev>
References: <75620@nixpkgs.nixlore.dev> <75620.rc357892997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75620#discussion_r357926180
X-GitHub-Login: dirkx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/apache-modules/mod_ca/default.nix b/pkgs/servers/http/apache-modules/mod_ca/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, fetchurl, gnused, coreutils, pkgconfig, apacheHttpd, openssl, openldap }:
> +
> +stdenv.mkDerivation rec {
> + baseurl = "https://redwax.eu/dist/rs/";

Ok - so rather than inherit it from the master / mother module -- we copy it into each of the other 12  sub/add-on modules (and do the same for the other values).  And then maintain all these values manually ?
