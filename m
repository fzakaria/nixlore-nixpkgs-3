From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/iwd: add `networks` and `interfaces` option
Date: Sat, 01 Aug 2020 20:13:06 +0000
Message-ID: <75800.rc463996149@nixpkgs.nixlore.dev>
In-Reply-To: <75800.rc463915426@nixpkgs.nixlore.dev>
References: <75800@nixpkgs.nixlore.dev> <75800.rc463915426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75800#discussion_r463996149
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

> Generally lists should be avoided as types, because they compose very badly. E.g. once you have a list of say 10 interfaces, if you want to remove one, you have to mkForce the 9 of them that you want, which is rather ugly

In theory I agree with your reasoning, but I don't think we should do that here: I mean, how many wireless network interfaces does an average machine have? Also, you probably have to specify those per machine(-type) either way due to the variety of different names due to udev's predictable interface-naming feature (which we have enabled by default).

I think that for such a small value, the (IMHO more intuitive) `listOf`type is preferrable.
