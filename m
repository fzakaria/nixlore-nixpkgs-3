From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Set of redwax modules (modular/federated PKI Tooling)
Date: Sat, 14 Dec 2019 16:54:18 +0000
Message-ID: <75620.rc357927466@nixpkgs.nixlore.dev>
In-Reply-To: <75620.rc357893413@nixpkgs.nixlore.dev>
References: <75620@nixpkgs.nixlore.dev> <75620.rc357893413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75620#discussion_r357927466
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

> quite a few distributions have the broken openssl versions as their base

Do you mean the switch from `openssl` `1.0.x` to `1.1.x`? We have also switched to `1.1.x` by default, but continue to ship `1.0.x` as well. Just trying to clarify what you mean by "broken".
