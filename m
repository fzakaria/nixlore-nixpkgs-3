From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-telegram: add module
Date: Mon, 01 Jul 2019 21:39:32 +0000
Message-ID: <63589.rc299227738@nixpkgs.nixlore.dev>
In-Reply-To: <63589.patch.fa7701925048@nixpkgs.nixlore.dev>
References: <63589@nixpkgs.nixlore.dev> <63589.patch.fa7701925048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63589#discussion_r299227738
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mautrix-telegram.nix b/nixos/modules/services/misc/mautrix-telegram.nix
> @@ -0,0 +1,155 @@
> [...]
> +      mkdir -p "$out"
> +
> +      # the configuration file is rewritten to include the registration tokens
> +      cp '${overrideConfigFile}' "$out/config.yaml"
> +      chmod +w "$out/config.yaml"
> +
> +      ${pkgs.buildPackages.mautrix-telegram}/bin/mautrix-telegram \
> +        --generate-registration \

What does this really do and why is it needed? It seems that this generates a new registration token every time this runs, which doesn't seem like something you'd want.
