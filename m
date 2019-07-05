From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-telegram: add module
Date: Fri, 05 Jul 2019 21:08:45 +0000
Message-ID: <63589.rc300796666@nixpkgs.nixlore.dev>
In-Reply-To: <63589.rc299226048@nixpkgs.nixlore.dev>
References: <63589@nixpkgs.nixlore.dev> <63589.rc299226048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63589#discussion_r300796666
X-GitHub-Login: infinisil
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

Yeah so you'd need to use a fully specified type as described in the RFC for this to work properly, forgot about that. So for now with `types.attrs` just setting all values without a mkDefault might be best. Unfortunately when users set certain values, all the defaults under that attr get cleared, but that's been the case for all options that use `types.attrs` previously too, so I'd say we just use that anyways for now.

I should note in the RFC that when it's merged we should go over this module to specify the type properly and set the `mkDefault`'s.
