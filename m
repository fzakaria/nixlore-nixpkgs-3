From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Set of redwax modules (modular/federated PKI Tooling)
Date: Sat, 14 Dec 2019 13:01:08 +0000
Message-ID: <75620.rc357916626@nixpkgs.nixlore.dev>
In-Reply-To: <75620.rc357893413@nixpkgs.nixlore.dev>
References: <75620@nixpkgs.nixlore.dev> <75620.rc357893413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75620#discussion_r357916626
X-GitHub-Login: aanderse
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

Sounds like a valid reason to include it here I guess. Who wrote that file? Can we find it online somewhere? Is any other distro using it? Every time we can fetch a file instead of keeping it in tree that is a win.

And documentation is key. We'll want all the facts documented, link to an upstream discussion/PR, notes as to when the file can be removed, etc... If you disappear for any reason someone else needs to track this.
