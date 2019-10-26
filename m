From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.xserver.imwheel: add module
Date: Sat, 26 Oct 2019 06:32:20 +0000
Message-ID: <71052.rc339288569@nixpkgs.nixlore.dev>
In-Reply-To: <71052.patch.7406c0af9820@nixpkgs.nixlore.dev>
References: <71052@nixpkgs.nixlore.dev> <71052.patch.7406c0af9820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71052#discussion_r339288569
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/imwheel.nix b/nixos/modules/services/x11/imwheel.nix
> @@ -0,0 +1,63 @@
> [...]
> +          '';
> +        };
> +
> +        rules = mkOption {
> +          type = types.attrsOf types.str;
> +          default = {};
> +          example = literalExample ''
> +            ".*" = \'\'

This evaluates to literally `\'\'`. If you want to escape `''` you need to use `'''` (three single ones)
