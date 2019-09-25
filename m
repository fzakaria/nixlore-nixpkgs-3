From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/fancontrol: init
Date: Wed, 25 Sep 2019 13:34:59 +0000
Message-ID: <69398.rc328125234@nixpkgs.nixlore.dev>
In-Reply-To: <69398.rc328090475@nixpkgs.nixlore.dev>
References: <69398@nixpkgs.nixlore.dev> <69398.rc328090475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69398#discussion_r328125234
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/fancontrol.nix b/nixos/modules/services/hardware/fancontrol.nix
> @@ -0,0 +1,39 @@
> [...]
> +    enable = mkOption {
> +      type = types.bool;
> +      default = false;
> +      example = true;
> +      description = "Whether to enable fancontrol (requires a configuration file, see pwmconfig)";
> +    };
> +
> +    configFile = mkOption {

if a fallback to /etc/fancontrol can be used, it could still "just work"
is there any documentation on the pattern you're suggesting, or do you know of an exemplary module?
configFile seems to be the conventional name for configuration files
