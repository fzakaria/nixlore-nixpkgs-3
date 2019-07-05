From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-telegram: add module
Date: Fri, 05 Jul 2019 16:10:37 +0000
Message-ID: <63589.rc300737659@nixpkgs.nixlore.dev>
In-Reply-To: <63589.rc299226048@nixpkgs.nixlore.dev>
References: <63589@nixpkgs.nixlore.dev> <63589.rc299226048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63589#discussion_r300737659
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mautrix-telegram.nix b/nixos/modules/services/misc/mautrix-telegram.nix
> @@ -0,0 +1,155 @@
> [...]
> +in {
> +  options = {
> +    services.mautrix-telegram = {
> +      enable = mkEnableOption "Mautrix-Telegram, a Matrix-Telegram hybrid puppeting/relaybot bridge";
> +
> +      config = mkOption rec {
> +        type = types.attrs;
> +        apply = recursiveUpdate default;

It also appear that the attribute set isn't recursively merged.
Nested definitions outside of the module override the whole parent attribute set.

For instance, setting `services.mautrix-telegram.logging.root.level = "DEBUG"` causes all the default attributes defined in `config.services.mautrix-telegram.config.logging` inside the module to be forgotten.
