From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Properly deprecate types.string
Date: Mon, 12 Aug 2019 20:43:56 +0000
Message-ID: <66346.rc313119587@nixpkgs.nixlore.dev>
In-Reply-To: <66346.patch.478e7184f88d@nixpkgs.nixlore.dev>
References: <66346@nixpkgs.nixlore.dev> <66346.patch.478e7184f88d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66346#discussion_r313119587
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/dd-agent/dd-agent.nix b/nixos/modules/services/monitoring/dd-agent/dd-agent.nix
> @@ -145,31 +145,31 @@ in {
> [...]
> -      type = types.uniq (types.nullOr types.string);
> +      type = types.nullOr types.str;
>      };
>  
>      postgresqlConfig = mkOption {
>        description = "Datadog PostgreSQL integration configuration";
>        default = null;
> -      type = types.uniq (types.nullOr types.string);

I'm a bit confused about these `*Config` options. Looking at the module code it seems `types.nullOr types.lines` would be most suitable. Or even `types.lines` with `""` as default and changing the "create file" condition from `!= null` to `!= ""`.

That said, I think looking this over goes outside the scope of this PR. Best keep the existing setup for now.
