From: "gazally" <gazally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yggdrasil: init at 0.3.8 and add service module
Date: Tue, 30 Jul 2019 23:02:05 +0000
Message-ID: <63863.rc308979440@nixpkgs.nixlore.dev>
In-Reply-To: <63863.rc308844546@nixpkgs.nixlore.dev>
References: <63863@nixpkgs.nixlore.dev> <63863.rc308844546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63863#discussion_r308979440
X-GitHub-Login: gazally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/yggdrasil.nix b/nixos/modules/services/networking/yggdrasil.nix
> @@ -0,0 +1,181 @@
> [...]
> +      description = "Yggdrasil Network Service";
> +      path = [ cfg.package ] ++ optional (configProvided && configFileProvided) pkgs.jq;
> +      bindsTo = [ "network-online.target" ];
> +      after = [ "network-online.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      preStart = ''
> +        ${generateConfig} | yggdrasil -normaliseconf -useconf > /run/yggdrasil/yggdrasil.conf

My intention with the use of `/etc` and `-normaliseconf` was to make it possible for someone armed with sudo to look in the obvious place (`/etc/yggdrasil.conf`) and find all the configuration values that their yggdrasil service is using. It's not necessary to get the service to work, but I found it helpful when experimenting with merging private keys from a file with the rest of the configuration in Nix.
