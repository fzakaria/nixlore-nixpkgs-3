From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add jackline and (updated) ocaml-dependencies
Date: Thu, 03 Nov 2016 12:01:11 +0000
Message-ID: <20090.rc86328314@nixpkgs.nixlore.dev>
In-Reply-To: <20090.patch.750342082b87@nixpkgs.nixlore.dev>
References: <20090@nixpkgs.nixlore.dev> <20090.patch.750342082b87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20090#discussion_r86328314
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/x509/default.nix b/pkgs/development/ocaml-modules/x509/default.nix
> @@ -1,28 +1,30 @@
> [...]
>    };
>  
> -  buildInputs = [ ocaml findlib ounit ];
> +  buildInputs = [ ocaml ocaml_oasis findlib ounit ppx_sexp_conv ];
>    propagatedBuildInputs = [ asn1-combinators nocrypto ];
>  
>    configureFlags = "--enable-tests";
> +  configurePhase = "./configure --prefix $out $configureFlags";

Isn’t the prefix set automatically?
