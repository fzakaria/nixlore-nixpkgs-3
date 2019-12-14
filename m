From: "dirkx" <dirkx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Set of redwax modules (modular/federated PKI Tooling)
Date: Sat, 14 Dec 2019 16:47:57 +0000
Message-ID: <75620.rc357927202@nixpkgs.nixlore.dev>
In-Reply-To: <75620.rc357893413@nixpkgs.nixlore.dev>
References: <75620@nixpkgs.nixlore.dev> <75620.rc357893413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75620#discussion_r357927202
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

I've put the URL of the pull request in; along with the likely version by which this file can be removed and some explanation as comments.

If that is unacceptable - the other option is to wait for version 0.2.2 of RedWax - which will have moved these files into the distribution (until August this was not needed - but as of November  - quite a few distributions have the broken openssl versions as their base).
