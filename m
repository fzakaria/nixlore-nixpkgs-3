From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] thanos: init at 0.6.0 & NixOS module
Date: Sun, 16 Jun 2019 13:52:33 +0000
Message-ID: <60500.rc294085362@nixpkgs.nixlore.dev>
In-Reply-To: <60500.rc290341610@nixpkgs.nixlore.dev>
References: <60500@nixpkgs.nixlore.dev> <60500.rc290341610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60500#discussion_r294085362
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/thanos/default.nix b/pkgs/servers/monitoring/thanos/default.nix
> @@ -0,0 +1,46 @@
> +{ stdenv, runCommandNoCC, makeWrapper, buildGoModule, fetchFromGitHub, bazaar }:
> +let
> +  bazaarNoCertValidation =
> +    runCommandNoCC "bzr-no-cert-validation" {
> +      inherit bazaar;
> +      buildInputs = [ makeWrapper ];
> +    } "makeWrapper $bazaar/bin/bzr $out/bin/bzr --add-flags -Ossl.cert_reqs=none";

Apparently `thanos-0.5.0` doesn't depend on `bzr` anymore so I removed the `overrideModAttrs` setting. 

It would still be nice to add a `enableBzr` flag but this can be done in a separate PR.
