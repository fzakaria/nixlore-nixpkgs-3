From: "bricewge" <bricewge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/deluge: add autFile, config and port options
Date: Tue, 04 Jun 2019 16:16:47 +0000
Message-ID: <58552.rc290380913@nixpkgs.nixlore.dev>
In-Reply-To: <58552.rc287600447@nixpkgs.nixlore.dev>
References: <58552@nixpkgs.nixlore.dev> <58552.rc287600447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58552#discussion_r290380913
X-GitHub-Login: bricewge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/deluge.nix b/nixos/modules/services/torrent/deluge.nix
> @@ -15,50 +39,160 @@ in {
> [...]
> +      };
> +    };
> +
> +    networking.firewall = mkIf (cfg.declarative && cfg.openFirewall) {
> +      allowedTCPPortRanges = optional (hasAttr "listen_ports" cfg.config)
> +        (listToRange cfg.config.listen_ports or listenPortsDefault);
> +      allowedUDPPortRanges = optional (hasAttr "listen_ports" cfg.config)
> +        (listToRange cfg.config.listen_ports or listenPortsDefault);

> Does opening these ports even do anything for most people? I never opened these in my config and everything seems to be working just fine.

Even though you can connect to some pairs this is probably due to some additions to BitTorrent protocol. If you want to seed [`bep03`](http://www.bittorrent.org/beps/bep_0003.html) the original protocol specification state it clearly:
> Common behavior is for a downloader to try to listen on port 6881 and if that port is taken try 6882, then 6883, etc. and give up after 6889.
