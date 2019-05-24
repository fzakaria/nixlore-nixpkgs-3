From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/deluge: add autFile, config and port options
Date: Fri, 24 May 2019 21:00:52 +0000
Message-ID: <58552.rc287513877@nixpkgs.nixlore.dev>
In-Reply-To: <58552.patch.2fa256bd553e@nixpkgs.nixlore.dev>
References: <58552@nixpkgs.nixlore.dev> <58552.patch.2fa256bd553e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58552#discussion_r287513877
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/deluge.nix b/nixos/modules/services/torrent/deluge.nix
> @@ -20,45 +44,143 @@ in {
> [...]
> +        User = "deluge";
> +        Group = "deluge";
> +      };
> +    };
> +
> +    networking.firewall = mkIf cfg.openFirewall {
> +      allowedTCPPorts = optional (hasAttr "daemon_port" cfg.config) cfg.config.daemon_port
> +        ++ optional cfg_web.enable cfg.web.port;

Oh and another thing I just noticed: Deluge has a fixed initial password for the web interface. So if you enable it and the port gets opened, anybody could just access the web client from outside, change the password, and screw stuff up. We can't leave it like this.

So you should either somehow make the password declarative so users have to specify it in their config, or add an `openFirewall` option specifically for the deluge-web, disabled by default, so people can set their password first locally, and then open the ports.
