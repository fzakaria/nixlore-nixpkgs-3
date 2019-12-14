From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Set of redwax modules (modular/federated PKI Tooling)
Date: Sat, 14 Dec 2019 19:54:28 +0000
Message-ID: <75620.rc357935207@nixpkgs.nixlore.dev>
In-Reply-To: <75620.rc357934217@nixpkgs.nixlore.dev>
References: <75620@nixpkgs.nixlore.dev> <75620.rc357934217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75620#discussion_r357935207
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/apache-modules/mod_scep/default.nix b/pkgs/servers/http/apache-modules/mod_scep/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  src = fetchurl {
> +    url = "https://redwax.eu/dist/rs/${pname}-${version}.tar.gz";
> +    sha256 = "14l8v6y6kx5dg8avb5ny95qdcgrw40ss80nqrgmw615mk7zcj81f";
> +  };
> +
> +  nativeBuildInputs = [ pkgconfig ];
> +  buildInputs =[mod_ca apr aprutil];
> +  inherit(mod_ca) configureFlags installFlags;

Only a mild dislike but, as long as it is communicated in `mod_ca` that the attributes are shared with reverse dependencies, it is the maintainer’s pain.
