From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: compute extraComponents from config
Date: Sat, 03 Feb 2018 08:57:29 +0000
Message-ID: <34494.rc165809294@nixpkgs.nixlore.dev>
In-Reply-To: <34494.patch.78c2ca326e43@nixpkgs.nixlore.dev>
References: <34494@nixpkgs.nixlore.dev> <34494.patch.78c2ca326e43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34494#discussion_r165809294
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/home-assistant.nix b/nixos/modules/services/misc/home-assistant.nix
> @@ -48,10 +62,22 @@ in {
> [...]
> +      '';
> +    };
> +
> +    autoExtraComponents = mkOption {
> +      default = true;
> +      type = types.bool;
> +      description = ''
> +        If set to <literal>true</literal>, the components used in <literal>config</config>

Just fyi this line broke building manpages because of the incorrect closing of `<literal>`.

Fixed in 7ebb82e04f17d96313f1d60c748f32a7f7bee9f6
