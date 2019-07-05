From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-telegram: add module
Date: Fri, 05 Jul 2019 18:34:57 +0000
Message-ID: <63589.rc300768976@nixpkgs.nixlore.dev>
In-Reply-To: <63589.rc299226048@nixpkgs.nixlore.dev>
References: <63589@nixpkgs.nixlore.dev> <63589.rc299226048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63589#discussion_r300768976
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

`types.attrs` doesn't merge recursively:
* "Telegraf extraConfig is not recursively merged": https://github.com/NixOS/nixpkgs/issues/32217
* https://github.com/NixOS/nixpkgs/blob/60e8fcf0e56ce881294b06bd1f40069016308162/lib/types.nix#L226
* https://github.com/NixOS/nixpkgs/blob/6cf583cf2f8d3cb89fa8a4d6edd86f4236862ea6/lib/trivial.nix#L79
