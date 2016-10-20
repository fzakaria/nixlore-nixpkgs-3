From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lighttpd: add Nextcloud sub-service
Date: Thu, 20 Oct 2016 05:56:18 +0000
Message-ID: <19703.rc84216733@nixpkgs.nixlore.dev>
In-Reply-To: <19703.rc84184890@nixpkgs.nixlore.dev>
References: <19703@nixpkgs.nixlore.dev> <19703.rc84184890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19703#discussion_r84216733
X-GitHub-Login: bjornfor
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

Good point. I'll consider using symlinks and look at how upstream describes the upgrade procedure, in particular regarding stale files. (BTW, Nextcloud warns about extra/stale files in its admin UI, so at least it's easy to do manual fixup.)
