From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/fancontrol: init
Date: Wed, 25 Sep 2019 14:05:27 +0000
Message-ID: <69398.rc328142542@nixpkgs.nixlore.dev>
In-Reply-To: <69398.rc328090475@nixpkgs.nixlore.dev>
References: <69398@nixpkgs.nixlore.dev> <69398.rc328090475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69398#discussion_r328142542
X-GitHub-Login: markuskowa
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

> if a fallback to /etc/fancontrol can be used, it could still "just work"

That would be against NixOS design principles. All config files in /etc should be maintained by NixOS. Allowing for manually maintained fallback files will lead to non-reproducible system.

For examples see `nixos/modules/tasks/filesystems/nfs.nix`  or `nixos/modules/services/amqp/rabbitmq.nix`
