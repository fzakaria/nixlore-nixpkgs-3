From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: Add bazaar support
Date: Wed, 31 Jul 2019 17:04:07 +0000
Message-ID: <65320.rc309331728@nixpkgs.nixlore.dev>
In-Reply-To: <65320.patch.609dac0ee370@nixpkgs.nixlore.dev>
References: <65320@nixpkgs.nixlore.dev> <65320.patch.609dac0ee370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65320#discussion_r309331728
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -33,10 +33,16 @@ let
>  
>    removeExpr = refs: ''remove-references-to ${lib.concatMapStrings (ref: " -t ${ref}") refs}'';
>  
> +  bazaarNoCertValidation =
> +    runCommandNoCC "bzr-no-cert-validation" {
> +      inherit bazaar;
> +      buildInputs = [ makeWrapper ];
> +    } "makeWrapper $bazaar/bin/bzr $out/bin/bzr --add-flags -Ossl.cert_reqs=none";

Is there a way to provide the cacert instead of disabling TLS altogether?
