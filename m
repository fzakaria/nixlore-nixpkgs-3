From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/iwd: add `networks` and `interfaces` option
Date: Sun, 02 Aug 2020 20:27:34 +0000
Message-ID: <75800.rc464120021@nixpkgs.nixlore.dev>
In-Reply-To: <75800.rc463915426@nixpkgs.nixlore.dev>
References: <75800@nixpkgs.nixlore.dev> <75800.rc463915426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75800#discussion_r464120021
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iwd.nix b/nixos/modules/services/networking/iwd.nix
> @@ -4,16 +4,142 @@ with lib;
> [...]
> +  options.networking.wireless.iwd = {
> +    enable = mkEnableOption "iwd";
> +
> +    interfaces = mkOption {
> +      type = types.nullOr (types.listOf types.str);
> +      example = [ "wlp2s0" ];
> +      apply = x: if x == null then x else concatStringsSep " " x;
> +      default = null;

Imo making this an `attrsOf bool` instead isn't a big cost, and it would set a good sample for other modules.

But also, a problem I haven't mentioned yet: `listOf` arguably breaks determinism of the module system, because it makes the order of elements depend on the order of module imports: Changing `imports = [ ./foo.nix ./bar.nix ];` doesn't have to evaluate to the same thing as `imports = [ ./bar.nix ./foo.nix ];` for `listOf` options. I previously had to fix a bug due to this with https://github.com/NixOS/nixpkgs/pull/77088.

I think `listOf` should really only be used when it's a single list value that's assigned, e.g. `services.xserver.synaptics.buttonsMap`. And I actually plan to make an RFC to slowly deprecate `listOf` because of the problems I mentioned above.
