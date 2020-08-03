From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/iwd: add `networks` and `interfaces` option
Date: Mon, 03 Aug 2020 17:08:19 +0000
Message-ID: <75800.rc464545143@nixpkgs.nixlore.dev>
In-Reply-To: <75800.rc463915426@nixpkgs.nixlore.dev>
References: <75800@nixpkgs.nixlore.dev> <75800.rc463915426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75800#discussion_r464545143
X-GitHub-Login: Ma27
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

> Imo making this an attrsOf bool instead isn't a big cost, and it would set a good sample for other modules.

I don't know tbh: I personally think that this interface is a little bit too clumsy.

> But also, a problem I haven't mentioned yet: listOf arguably breaks determinism of the module system

OTOH you sometimes have to depend on the order of values in a list which doesn't work anymore with attrs as those are always ordered alphabetically, right? Anyway, I don't see why this issue applies here.
