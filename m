From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] thanos: init at 0.6.0 & NixOS module
Date: Wed, 05 Jun 2019 19:02:42 +0000
Message-ID: <60500.rc290889507@nixpkgs.nixlore.dev>
In-Reply-To: <60500.rc290341610@nixpkgs.nixlore.dev>
References: <60500@nixpkgs.nixlore.dev> <60500.rc290341610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60500#discussion_r290889507
X-GitHub-Login: kalbasit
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

I understand the need to be able to support overriding the go-modules and I would leave that. I'm just thinking that any package using `bzr` will have to copy your hack over to their package and most likely spend time figuring out why they're getting a TLS error in the first place. We could maybe control it with a flag defaulting to false? Something like `enable-bzr ? false`?
