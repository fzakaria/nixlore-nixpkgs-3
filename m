From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lighttpd: add Nextcloud sub-service
Date: Wed, 19 Oct 2016 22:55:30 +0000
Message-ID: <19703.rc84184890@nixpkgs.nixlore.dev>
In-Reply-To: <19703.patch.3c3bd649906f@nixpkgs.nixlore.dev>
References: <19703@nixpkgs.nixlore.dev> <19703.patch.3c3bd649906f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19703#discussion_r84184890
X-GitHub-Login: fpletz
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

Does Nextcloud really need its source/data to be writable? If not, I would prefer symlinks. For instance if files are removed upstream, they wouldn't be removed in the install prefix because rsync hasn't the `--delete` flag which you can't use anyway in this case without deleting the state/data.
