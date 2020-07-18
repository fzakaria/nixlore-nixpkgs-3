From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/iwd: add `networks` and `interfaces` option
Date: Sat, 18 Jul 2020 15:16:51 +0000
Message-ID: <75800.rc456799388@nixpkgs.nixlore.dev>
In-Reply-To: <75800.rc379347128@nixpkgs.nixlore.dev>
References: <75800@nixpkgs.nixlore.dev> <75800.rc379347128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75800#discussion_r456799388
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iwd.nix b/nixos/modules/services/networking/iwd.nix
> @@ -4,16 +4,141 @@ with lib;
> [...]
> +      type = types.nullOr (types.listOf types.str);
> +      example = [ "wlp2s0" ];
> +      apply = x: if x == null then x else concatStringsSep " " x;
> +      default = null;
> +      description = ''
> +        List of interfaces to use.
> +      '';
> +    };

@dtzWill any updates here?
