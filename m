From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/authentik: init module, nixosTests/authentik: init tests
Date: Mon, 02 Feb 2026 18:20:15 +0000
Message-ID: <456491.rc2755665070@nixpkgs.nixlore.dev>
In-Reply-To: <456491.patch.18b61d8e8ece@nixpkgs.nixlore.dev>
References: <456491@nixpkgs.nixlore.dev> <456491.patch.18b61d8e8ece@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456491#discussion_r2755665070
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260202182015.8VlE-yRHoeBW-b4INB3Ej4fTyJ3PcbEnAsEsZq2jvRE@z>

> diff --git a/nixos/modules/services/security/authentik.nix b/nixos/modules/services/security/authentik.nix
> @@ -0,0 +1,351 @@
> [...]
> +      # it should look like a path.
> +      check = it: lib.isString it && lib.types.path.check it;
> +    }
> +  );
> +
> +  mkEnvOptions = name: global: {
> +    environment = mkOption {
> +      type = types.attrsOf types.str;

Please use a `freeformType` and specify the defaults in it rather than in e.g. `config.services.authentik.server.environment`.
