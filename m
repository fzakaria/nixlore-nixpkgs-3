From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] thanos: init at 0.6.0 & NixOS module
Date: Wed, 05 Jun 2019 10:32:27 +0000
Message-ID: <60500.rc290675607@nixpkgs.nixlore.dev>
In-Reply-To: <60500.rc290341610@nixpkgs.nixlore.dev>
References: <60500@nixpkgs.nixlore.dev> <60500.rc290341610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60500#discussion_r290675607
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

We could add it to `nativeBuildInputs` by default but that would cause an unnecessary build dependency for all go-modules (except for `thanos` of course).

However [`git` is also added by default](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/go-modules/generic/default.nix#L39) so there's precedent. OTOH `git` is used by most go-modules while `bzr` isn't. 

In general I think it's worthwhile to have support for overriding go-modules.
