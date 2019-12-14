From: "dirkx" <dirkx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Set of redwax modules (modular/federated PKI Tooling)
Date: Sat, 14 Dec 2019 10:48:50 +0000
Message-ID: <75620.rc357910725@nixpkgs.nixlore.dev>
In-Reply-To: <75620.rc357893413@nixpkgs.nixlore.dev>
References: <75620@nixpkgs.nixlore.dev> <75620.rc357893413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75620#discussion_r357910725
X-GitHub-Login: dirkx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/apache-modules/mod_csr/default.nix b/pkgs/servers/http/apache-modules/mod_csr/default.nix
> @@ -0,0 +1,23 @@
> [...]
> + };
> + 
> + src = fetchurl {
> +   url = "${mod_ca.baseurl}${name}-${meta.version}${mod_ca.suffix}";
> +   sha256 = "01sdvv07kchdd6ssrmd2cbhj50qh2ibp5g5h6jy1jqbzp0b3j9ja";
> + };
> + buildInputs = [ mod_ca gnused coreutils pkgconfig apacheHttpd apr aprutil openssl openldap ];
> + preBuild = "cp ${./openssl_setter_compat.h} openssl_setter_compat.h";

That PR is working its way through OpenSSL - basically this is a set of forgotten setters/getters. But introducing them introduced another discussion about 1) if the original API is right. 2) the realisation that a lot more were forgotten and 3) concerns that introducing the setters for all of them will perhaps mean an API breaking change about how X509_ALGO* memory is handled - so this will take more than just a few months to propagate through.   And when it does - we have about 9 releases in the 1.x series that have this forgotten call.
