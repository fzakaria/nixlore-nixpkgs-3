From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/iwd: add `networks` and `interfaces` option
Date: Sat, 01 Aug 2020 03:24:09 +0000
Message-ID: <75800.rc463915426@nixpkgs.nixlore.dev>
In-Reply-To: <75800.patch.517b290754f6@nixpkgs.nixlore.dev>
References: <75800@nixpkgs.nixlore.dev> <75800.patch.517b290754f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75800#discussion_r463915426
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

Generally lists should be avoided as types, because they compose very badly. E.g. once you have a list of say 10 interfaces, if you want to remove one, you have to `mkForce` the 9 of them that you want, which is rather ugly. Instead I suggest using `types.attrsOf types.bool`, allowing you to use `{ wlp2s0 = true; }` to enable one and `{ wlp2s0 = mkForce false; }` to disable it anywhere else again.

In addition, avoid using `apply`, since it makes reading config values for other modules tricky. E.g. in this case, to figure out whether any interface is enabled, they'd have to split `config.networking.wireless.iwd` on empty chars first.
