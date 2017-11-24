From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildkite-agent: secrecy improvements: non-store, non-Nix-source provisioning of secrets
Date: Fri, 24 Nov 2017 17:10:43 +0000
Message-ID: <31979.rc153007851@nixpkgs.nixlore.dev>
In-Reply-To: <31979.rc152948975@nixpkgs.nixlore.dev>
References: <31979@nixpkgs.nixlore.dev> <31979.rc152948975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31979#discussion_r153007851
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/buildkite-agent.nix b/nixos/modules/services/continuous-integration/buildkite-agent.nix
> @@ -3,16 +3,11 @@
>  with lib;
>  
>  let
> +  ## isPath :: String -> Bool
> +  isPath = x: !(isAttrs x || isList x || isFunction x || isString x || isInt x || isBool x || isNull x)

@deepfire needs to be removed
