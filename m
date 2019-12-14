From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Set of redwax modules (modular/federated PKI Tooling)
Date: Sat, 14 Dec 2019 19:31:44 +0000
Message-ID: <75620.rc357934181@nixpkgs.nixlore.dev>
In-Reply-To: <75620@nixpkgs.nixlore.dev>
References: <75620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75620#discussion_r357934181
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/apache-modules/mod_pkcs12/default.nix b/pkgs/servers/http/apache-modules/mod_pkcs12/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://redwax.eu/dist/rs/${pname}-${version}.tar.gz";
> +    sha256 = "0by4qfjs3a8q0amzwazfq8ii6ydv36v2mjga0jzc9i6xyl4rs6ai";
> +  };
> +
> +  nativeBuildInputs = [ pkgconfig ];
> +  buildInputs =[mod_ca apr aprutil];

Consistent spacing is always nice:
```suggestion
  buildInputs = [ mod_ca apr aprutil ];
```
