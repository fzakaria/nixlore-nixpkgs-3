From: "bqv" <bqv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/iwd: add `networks` and `interfaces` option
Date: Sun, 02 Aug 2020 18:04:55 +0000
Message-ID: <75800.rc464105978@nixpkgs.nixlore.dev>
In-Reply-To: <75800.rc463915426@nixpkgs.nixlore.dev>
References: <75800@nixpkgs.nixlore.dev> <75800.rc463915426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75800#discussion_r464105978
X-GitHub-Login: bqv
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

As this isn't something I forsee anyone overriding anywhere but the same place it's set, I think it's perfectly reasonable to leave it as a list, though I also agree generally with the idea
