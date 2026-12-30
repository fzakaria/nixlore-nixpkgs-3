From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] unpackerr: 0.16.1 -> 1.1.1, nixos/unpackerr: configure via environment variables
Date: Wed, 30 Dec 2026 20:56:39 +0000
Message-ID: <581672.rc5102979679@nixpkgs.nixlore.dev>
In-Reply-To: <581672.rc5100811020@nixpkgs.nixlore.dev>
References: <581672@nixpkgs.nixlore.dev> <581672.rc5100811020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581672#discussion_r5102979679
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230205639.q0_fLQVkXC2NjH95flsfdFwDH1PFcJOQMO6RGMKH3P0@z>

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

I modified `settingsType` so that the type checker should catch the environment variable names. For the values, allowing for systemd specifier expansion was purposful, and the code already uses it. I would prefer a docs solution here, so I added a line to the settings description that literal `%` needs to be escaped like `%%`.
