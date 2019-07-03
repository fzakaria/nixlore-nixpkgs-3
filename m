From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-telegram: add module
Date: Wed, 03 Jul 2019 05:10:01 +0000
Message-ID: <63589.rc299778537@nixpkgs.nixlore.dev>
In-Reply-To: <63589.rc299227738@nixpkgs.nixlore.dev>
References: <63589@nixpkgs.nixlore.dev> <63589.rc299227738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63589#discussion_r299778537
X-GitHub-Login: pacien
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

Comment added.

I think we should completely drop the registration file generation (https://github.com/NixOS/nixpkgs/pull/63589#discussion_r299776399).
