From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lighttpd: add Nextcloud sub-service
Date: Fri, 16 Dec 2016 23:52:09 +0000
Message-ID: <19703.rc92905407@nixpkgs.nixlore.dev>
In-Reply-To: <19703.rc84184890@nixpkgs.nixlore.dev>
References: <19703@nixpkgs.nixlore.dev> <19703.rc84184890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19703#discussion_r92905407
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

@schneefux: Do you know if Nextcloud is smart enough to output the $NEXTCLOUD_CONFIG path in the command it presents to the user to perform upgrades? (```NEXTCLOUD_CONFIG=...  ./occ [...]```)

Until it does that, I'd prefer the dumb rsync approach. That way the upgrades will be less painful I think.
