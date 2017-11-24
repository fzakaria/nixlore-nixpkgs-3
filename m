From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildkite-agent: secrecy improvements: non-store, non-Nix-source provisioning of secrets
Date: Fri, 24 Nov 2017 17:09:47 +0000
Message-ID: <31979.rc153007755@nixpkgs.nixlore.dev>
In-Reply-To: <31979.patch.c6f94c94011d@nixpkgs.nixlore.dev>
References: <31979@nixpkgs.nixlore.dev> <31979.patch.c6f94c94011d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31979#discussion_r153007755
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/buildkite-agent.nix b/nixos/modules/services/continuous-integration/buildkite-agent.nix
> @@ -15,12 +15,12 @@ in
>      services.buildkite-agent = {
>        enable = mkEnableOption "buildkite-agent";
>  
> -      token = mkOption {
> -        type = types.either types.str types.path;
> +      tokenPath = mkOption {

The rename can only be done on master, for 17.09 we'll have to keep backwards compatibility :(

For master use `mkRenamedOptionModule` for renaming
