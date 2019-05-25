From: "bricewge" <bricewge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/deluge: add autFile, config and port options
Date: Sat, 25 May 2019 08:43:35 +0000
Message-ID: <58552.rc287556104@nixpkgs.nixlore.dev>
In-Reply-To: <58552.rc287513877@nixpkgs.nixlore.dev>
References: <58552@nixpkgs.nixlore.dev> <58552.rc287513877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58552#discussion_r287556104
X-GitHub-Login: bricewge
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

Thinking about it some more the `daemon_port` too shouldn't be open unless some SSL certificates are in place. The [doc](https://dev.deluge-torrent.org/wiki/UserGuide/ThinClient#CreateSSHTunnel) explain how to connect to the daemon securely.
WDYT?
