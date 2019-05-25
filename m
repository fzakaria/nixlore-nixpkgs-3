From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/deluge: add autFile, config and port options
Date: Sat, 25 May 2019 13:21:53 +0000
Message-ID: <58552.rc287562691@nixpkgs.nixlore.dev>
In-Reply-To: <58552.rc287513877@nixpkgs.nixlore.dev>
References: <58552@nixpkgs.nixlore.dev> <58552.rc287513877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58552#discussion_r287562691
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

That's a bit of a bummer.. If we don't open any ports at all, we should mention in the `enable`'s option description how to connect from outside. Linking to those docs on SSH forwarding would be good, and mention VPN as well. In addition we should mention the security risks of opening the ports.
