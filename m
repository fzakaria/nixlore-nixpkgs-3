From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Modern RabbitMQ
Date: Tue, 13 Feb 2018 13:18:44 +0000
Message-ID: <34265.rc167860695@nixpkgs.nixlore.dev>
In-Reply-To: <34265.patch.3a4e9278d622@nixpkgs.nixlore.dev>
References: <34265@nixpkgs.nixlore.dev> <34265.patch.3a4e9278d622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34265#discussion_r167860695
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/amqp/rabbitmq.nix b/nixos/modules/services/amqp/rabbitmq.nix
> @@ -4,14 +4,21 @@ with lib;
> [...]
> -  config_file_wo_suffix = builtins.substring 0 ((builtins.stringLength config_file) - 7) config_file;
> +
> +  inherit (builtins) concatStringsSep;
> +  inherit (lib) mapAttrsToList;
> +
> +  config_file_content = concatStringsSep "\n" (mapAttrsToList (name: value: "${name} = ${toString value}") cfg.configItems);
> +  config_file = pkgs.writeText "rabbitmq.conf" config_file_content;
> +  config_file_wo_suffix = builtins.substring 0 ((builtins.stringLength config_file) - 5) config_file;

These `_wo_suffix` paths seem a bit sketchy. Does rabbitmq add `.config` automatically and is there no way around that?.
Took me a while to get that this code is shortening the storepath file string …
