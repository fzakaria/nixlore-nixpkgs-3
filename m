From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Properly deprecate types.string
Date: Mon, 12 Aug 2019 21:46:25 +0000
Message-ID: <66346.rc313142890@nixpkgs.nixlore.dev>
In-Reply-To: <66346.rc313119587@nixpkgs.nixlore.dev>
References: <66346@nixpkgs.nixlore.dev> <66346.rc313119587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66346#discussion_r313142890
X-GitHub-Login: infinisil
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

I usually like to have `null` mean no value. While it doesn't make a difference here, for `nullOr path`, there wouldn't be a sensible null value of the type just `path`.

I'll change this to `nullOr lines` though
