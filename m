From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildkite-agent: secrecy improvements: non-store, non-Nix-source provisioning of secrets
Date: Fri, 24 Nov 2017 11:23:57 +0000
Message-ID: <31979.rc152948904@nixpkgs.nixlore.dev>
In-Reply-To: <31979.patch.c6f94c94011d@nixpkgs.nixlore.dev>
References: <31979@nixpkgs.nixlore.dev> <31979.patch.c6f94c94011d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31979#discussion_r152948904
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/buildkite-agent.nix b/nixos/modules/services/continuous-integration/buildkite-agent.nix
> @@ -21,9 +16,11 @@ in
>        enable = mkEnableOption "buildkite-agent";
>  
>        token = mkOption {
> -        type = types.str;
> +        type = types.either types.str types.path;

I think we should break backwards compatibility here, since the old method was insecure.

We should just allow `types.path`.
