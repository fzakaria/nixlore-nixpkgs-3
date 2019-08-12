From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] clight: init
Date: Mon, 12 Aug 2019 02:45:02 +0000
Message-ID: <64309.rc312769982@nixpkgs.nixlore.dev>
In-Reply-To: <64309.patch.7c8ea897be91@nixpkgs.nixlore.dev>
References: <64309@nixpkgs.nixlore.dev> <64309.patch.7c8ea897be91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64309#discussion_r312769982
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/clight.nix b/nixos/modules/services/x11/clight.nix
> @@ -0,0 +1,111 @@
> [...]
> +
> +    settings = let
> +      validConfigTypes = with types; either int (either str (either bool float));
> +    in mkOption {
> +      type = with types; attrsOf (nullOr (either validConfigTypes (listOf validConfigTypes)));
> +      default = {};
> +      description = ''
> +        Additional configuration to extend clight.conf.

Can you add an `example`? And referring to https://github.com/FedeDP/Clight/blob/master/Extra/clight.conf would be nice too (link syntax is `<link xlink:href="https://example.com"/>`)
