From: "schneefux" <schneefux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lighttpd: add Nextcloud sub-service
Date: Wed, 26 Oct 2016 15:45:02 +0000
Message-ID: <19703.rc85154490@nixpkgs.nixlore.dev>
In-Reply-To: <19703.rc84184890@nixpkgs.nixlore.dev>
References: <19703@nixpkgs.nixlore.dev> <19703.rc84184890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19703#discussion_r85154490
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/lighttpd/nextcloud.nix b/nixos/modules/services/web-servers/lighttpd/nextcloud.nix
> @@ -0,0 +1,118 @@
> [...]
> +  };
> +
> +  config = mkIf (config.services.lighttpd.enable && cfg.enable) {
> +
> +    systemd.services.lighttpd.preStart =
> +      ''
> +        echo "Setting up Nextcloud in ${cfg.installPrefix}/"
> +        ${pkgs.rsync}/bin/rsync -a "${cfg.package}/" "${cfg.installPrefix}/"

Serve files from `${nextcloud}` and set the environment variable `$NEXTCLOUD_CONFIG` to a configuration directory, you don't need to copy or symlink anything.
See #18761 for an example 😃
