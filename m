From: "dirkx" <dirkx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Set of redwax modules (modular/federated PKI Tooling)
Date: Sat, 14 Dec 2019 17:51:55 +0000
Message-ID: <75620.rc357929929@nixpkgs.nixlore.dev>
In-Reply-To: <75620.rc357893308@nixpkgs.nixlore.dev>
References: <75620@nixpkgs.nixlore.dev> <75620.rc357893308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75620#discussion_r357929929
X-GitHub-Login: dirkx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/apache-modules/mod_ca/default.nix b/pkgs/servers/http/apache-modules/mod_ca/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +   sha256 = "1pxapjrzdsk2s25vhgvf56fkakdqcbn9hjncwmqh0asl1pa25iic";
> + };
> +
> + buildInputs = [ gnused coreutils pkgconfig apacheHttpd openssl openldap ];
> +
> + configurePlatforms = [];
> + configureFlags = [
> +       "--with-apxs=${apacheHttpd.dev}/bin/apxs"

So we do something a bit unusual and that is we have a main apache module (mod_ca) and then modules that need both the apache dl/apxs -and- mod-ca. So that means that you are not just runtime pulling dl's from any path - but also includes during build. So this is a bit like why you somethings see a libperl or libpython next to a mod_perl stub.

Regardless - we cannot install them in the APXS provided location for modules -- as this one is private to httpd (/nix/store/m15l5xmr2s02sji9yh91nip6b6hrr8r4-apache-httpd-2.4.41/modules/mod_include.so).

But no problem to change this to modules - and then do the same 'SED'
