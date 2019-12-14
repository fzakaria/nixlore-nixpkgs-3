From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Set of redwax modules (modular/federated PKI Tooling)
Date: Sat, 14 Dec 2019 16:34:27 +0000
Message-ID: <75620.rc357926536@nixpkgs.nixlore.dev>
In-Reply-To: <75620.rc357892997@nixpkgs.nixlore.dev>
References: <75620@nixpkgs.nixlore.dev> <75620.rc357892997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75620#discussion_r357926536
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

Well I counted 7 other packages... but yes, essentially. I try to keep things as straight forward as possible for first time contributors. There are definitely some nice ways to abstract this out that you'll find around nixpkgs, but unless you really expect `https://redwax.eu/dist/rs/` to change often I don't see it being a problem. And even in that case a tool like `sed` goes a long way.

Feel free to copy/paste from the [code I provided you with.](https://github.com/NixOS/nixpkgs/compare/master...aanderse:httpd-redwax?expand=1)
