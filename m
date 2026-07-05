From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/authentik: init module, nixosTests/authentik: init tests
Date: Sun, 05 Jul 2026 10:44:23 +0000
Message-ID: <456491.rc3524714048@nixpkgs.nixlore.dev>
In-Reply-To: <456491.rc2755665070@nixpkgs.nixlore.dev>
References: <456491@nixpkgs.nixlore.dev> <456491.rc2755665070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456491#discussion_r3524714048
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260705104423.CsnmpSpgen8ir1DUoZZTwAPsOpcv556BRMKVk4soeLo@z>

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

these are not really defaults, e.g. the `AUTHENTIK_POSTGRES__*` options should be set via `config.services.authentik.database` and not via the environment.
