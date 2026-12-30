From: "Wekuz" <Wekuz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] unpackerr: 0.16.1 -> 1.1.1, nixos/unpackerr: configure via environment variables
Date: Wed, 30 Dec 2026 17:06:55 +0000
Message-ID: <581672.rc5100811020@nixpkgs.nixlore.dev>
In-Reply-To: <581672.patch.f8c005a10756@nixpkgs.nixlore.dev>
References: <581672@nixpkgs.nixlore.dev> <581672.patch.f8c005a10756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581672#discussion_r5100811020
X-GitHub-Login: Wekuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230170655.MO2CfggIyIih1Q6BO2tt18VqrER9uf2Hm00EoCJwT_c@z>

> diff --git a/nixos/modules/services/misc/unpackerr.nix b/nixos/modules/services/misc/unpackerr.nix
> @@ -1,102 +1,211 @@
> [...]
> +    if isAttrs value then
> +      concatMapAttrs (
> +        key: toEnv (!keepCase && elem key mapSettings) "${name}_${if keepCase then key else toUpper key}"
> +      ) value
> +    else if isList value then
> +      mergeAttrsList (imap0 (index: toEnv false "${name}_${toString index}") value)
> +    else
> +      optionalAttrs (!isNull value) { ${name} = mkValueStringDefault { } value; };

There is no environment variable name validation. AFAIK there are some rules what can be in a env var name. Maybe there is a Nix command for that. If not, I am not sure if actual validation would be realistic as the rules might be long and complex or whatever, but at least a comment or note somewhere would be useful.
For example:
$ ABC=123
$ echo $ABC
123
$ CB-A=321
zsh: command not found: CB-A=321
$ echo $CB-A
-A
