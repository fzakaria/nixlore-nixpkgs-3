From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Set of redwax modules (modular/federated PKI Tooling)
Date: Sat, 14 Dec 2019 03:03:54 +0000
Message-ID: <75620.rc357893082@nixpkgs.nixlore.dev>
In-Reply-To: <75620.r332192469@nixpkgs.nixlore.dev>
References: <75620@nixpkgs.nixlore.dev> <75620.r332192469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75620#discussion_r357893082
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/apache-modules/mod_ca/default.nix b/pkgs/servers/http/apache-modules/mod_ca/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, fetchurl, gnused, coreutils, pkgconfig, apacheHttpd, openssl, openldap }:
> +
> +stdenv.mkDerivation rec {
> + baseurl = "https://redwax.eu/dist/rs/";
> + name = "mod_ca";

For packages you should use `pname` in combination with `version` so that `name` is properly generated (as `name = pname + '-' + name`). So in this case you want
```
pname = "mod_ca";
version = "0.2.1";
```
and then `name` can be omitted.
