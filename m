From: "dirkx" <dirkx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Set of redwax modules (modular/federated PKI Tooling)
Date: Sat, 14 Dec 2019 17:49:53 +0000
Message-ID: <75620.rc357929841@nixpkgs.nixlore.dev>
In-Reply-To: <75620.rc357892997@nixpkgs.nixlore.dev>
References: <75620@nixpkgs.nixlore.dev> <75620.rc357892997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75620#discussion_r357929841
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

Ok done that. I've left the other (static) values in as inherit from the master. 

Is that ok - or shall I copy those in too ?

Mother:
```
    meta = with stdenv.lib; {
    description = "RedWax CA service module";

    homepage = "https://redwax.eu";
    license = licenses.asl20;
    platforms = platforms.unix;
    maintainers = with maintainers; [dirkx minfrin mvdb];
  };
```
and for the subs:
```
  meta = with stdenv.lib; {
    description = "RedWax CA service module to handle Certificate Signing Requests";

    inherit(mod_ca.meta) license platforms maintainers homepage;
  };

```
