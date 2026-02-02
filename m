From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/authentik: init module, nixosTests/authentik: init tests
Date: Mon, 02 Feb 2026 18:21:43 +0000
Message-ID: <456491.rc2755671131@nixpkgs.nixlore.dev>
In-Reply-To: <456491.patch.18b61d8e8ece@nixpkgs.nixlore.dev>
References: <456491@nixpkgs.nixlore.dev> <456491.patch.18b61d8e8ece@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456491#discussion_r2755671131
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260202182143.5PNH2km8XNxnNe9-dnJsmcROfDtpz2A9JJun4IgtY2s@z>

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

Why is this needed if there's already `environmentFile`?
