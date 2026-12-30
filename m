From: "Wekuz" <Wekuz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] unpackerr: 0.16.1 -> 1.1.1, nixos/unpackerr: configure via environment variables
Date: Wed, 30 Dec 2026 18:00:18 +0000
Message-ID: <581672.rc5101315775@nixpkgs.nixlore.dev>
In-Reply-To: <581672.rc5100811020@nixpkgs.nixlore.dev>
References: <581672@nixpkgs.nixlore.dev> <581672.rc5100811020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581672#discussion_r5101315775
X-GitHub-Login: Wekuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230180018.Izgzky2bweOuUirkrS64aDOKzZFOSSg251m4nDtiXH0@z>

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

For example if a webhook's url for some reason contained the British pound (https://example.org/£) it would be this: `services.unpackerr.settings.webhook.discord.url = "https://example.org/%c2%a3";`
Which would generate:
`Environment="UN_WEBHOOK_discord_URL=https://example.org/%c2%a3"`
Which would be interpreted by systemd as this:
`UN_WEBHOOK_discord_URL=https://example.org/%c2x86-643`
