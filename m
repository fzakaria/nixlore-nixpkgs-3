From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/activation: warn about deprecated activation scripts
Date: Fri, 28 Aug 2026 13:13:42 +0000
Message-ID: <557322.rc3880860881@nixpkgs.nixlore.dev>
In-Reply-To: <557322.patch.034c17d40480@nixpkgs.nixlore.dev>
References: <557322@nixpkgs.nixlore.dev> <557322.patch.034c17d40480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557322#discussion_r3880860881
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260828131342.V0I_jElkmygauvRPuHpkq3wwU_MTfSDpNpQqUK22jhQ@z>

> diff --git a/nixos/modules/system/activation/restrict-activation-scripts.nix b/nixos/modules/system/activation/restrict-activation-scripts.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +{
> +  meta.maintainers = with lib.maintainers; [ rvdp ];
> +
> +  config = {
> +    warnings = lib.optional (offenders != [ ]) ''
> +      Activation scripts are deprecated and will be removed soon.
> +      See https://github.com/NixOS/nixpkgs/issues/475305 for alternatives.

We should definitely mention https://wiki.nixos.org/wiki/Replacing_activationScripts here
