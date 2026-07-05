From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/authentik: init module, nixosTests/authentik: init tests
Date: Sun, 05 Jul 2026 10:39:28 +0000
Message-ID: <456491.rc3524708054@nixpkgs.nixlore.dev>
In-Reply-To: <456491.rc2755671131@nixpkgs.nixlore.dev>
References: <456491@nixpkgs.nixlore.dev> <456491.rc2755671131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456491#discussion_r3524708054
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260705103928.m5j93FiU37o-vJ3sSQItYmvDk-_WqwpKnDu5wGz-3ps@z>

> diff --git a/nixos/modules/services/security/authentik.nix b/nixos/modules/services/security/authentik.nix
> @@ -0,0 +1,351 @@
> [...]
> +        ```
> +        AUTHENTIK_SECRET_KEY=<secret>
> +        AUTHENTIK_POSTGRESQL__PASSWORD=<pass>
> +        ```
> +      '';
> +    };
> +
> +    secretFiles = mkOption {

Several people prefer individual files for use with nix-sops etc
