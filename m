From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] keepalived service: init
Date: Mon, 13 Feb 2017 23:20:41 +0000
Message-ID: <22755.rc100924793@nixpkgs.nixlore.dev>
In-Reply-To: <22755@nixpkgs.nixlore.dev>
References: <22755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22755#discussion_r100924793
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/keepalived.nix b/nixos/modules/services/networking/keepalived.nix
> @@ -0,0 +1,53 @@
> [...]
> +        description = ''
> +          Whether to enable Keepalived.
> +        '';
> +      };
> +
> +      extraConfig = mkOption {
> +        type = types.nullOr types.lines;
> +        default = null;

I think this default value will fail to evaluate (unless explicitly converted to a string with `toString` in `keepalivedConf` above). I think just using an empty string here is okay anyway.
