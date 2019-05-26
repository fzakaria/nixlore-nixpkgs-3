From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/deluge: add autFile, config and port options
Date: Sun, 26 May 2019 14:29:01 +0000
Message-ID: <58552.rc287600447@nixpkgs.nixlore.dev>
In-Reply-To: <58552.patch.2fa256bd553e@nixpkgs.nixlore.dev>
References: <58552@nixpkgs.nixlore.dev> <58552.patch.2fa256bd553e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58552#discussion_r287600447
X-GitHub-Login: infinisil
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

This doesn't work like that, because it still only opens the ports when `listen_ports` is set in the config, and `listenPortsDefault` won't ever be used (in fact it's undefined right now). This is what should work:

```nix
{
  allowedTCPRanges = singleton (listToRange (cfg.config.listen_ports or [6881 6891]));
}
```

But now I'm also noticing that those ports won't even be used if `random_port` is enabled (which it is by default), so you should make this

```nix
{
  networking.firewall = mkIf (cfg.declarative && cfg.openFirewall && !(cfg.config.random_port or true)) {
    allowedTCPPortRanges = singleton (listToRange (cfg.config.listen_ports or [6881 6891]));
    allowedUDPPortRanges = singleton (listToRange (cfg.config.listen_ports or [6881 6891]));
  };
}
```

And now I'm debating whether it's worth even putting this in the module, because I'd think most people would want `openFirewall` to open the daemon or web port, which it doesn't even do now, and with the default settings it doesn't even open anything unless you turn off `random_port` (which most users will leave enabled). Does opening these ports even do anything for most people? I never opened these in my config and everything seems to be working just fine.
