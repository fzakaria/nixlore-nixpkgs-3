From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Set of redwax modules (modular/federated PKI Tooling)
Date: Sat, 14 Dec 2019 03:02:05 +0000
Message-ID: <75620.rc357892997@nixpkgs.nixlore.dev>
In-Reply-To: <75620.r332192469@nixpkgs.nixlore.dev>
References: <75620@nixpkgs.nixlore.dev> <75620.r332192469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75620#discussion_r357892997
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

We don't typically share variables like this across different packages. It might seem tedious for this PR, but it's just a few lines to copy/paste. There are some more advanced techniques you could use to parameterize this so you would only need to set it once, but for a first PR let's keep it simple and just type it in a few times, once per package.
