From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-telegram: add module
Date: Fri, 05 Jul 2019 16:17:01 +0000
Message-ID: <63589.rc300739126@nixpkgs.nixlore.dev>
In-Reply-To: <63589.rc299227738@nixpkgs.nixlore.dev>
References: <63589@nixpkgs.nixlore.dev> <63589.rc299227738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63589#discussion_r300739126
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

Registration file generation removed (https://github.com/NixOS/nixpkgs/pull/63589#discussion_r300739042).
