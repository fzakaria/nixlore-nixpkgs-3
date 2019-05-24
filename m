From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/deluge: add autFile, config and port options
Date: Fri, 24 May 2019 14:28:37 +0000
Message-ID: <58552.rc287384902@nixpkgs.nixlore.dev>
In-Reply-To: <58552.patch.2fa256bd553e@nixpkgs.nixlore.dev>
References: <58552@nixpkgs.nixlore.dev> <58552.patch.2fa256bd553e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58552#discussion_r287384902
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/deluge.nix b/nixos/modules/services/torrent/deluge.nix
> @@ -20,45 +44,143 @@ in {
> [...]
> +      };
> +    };
> +
> +    networking.firewall = mkIf cfg.openFirewall {
> +      allowedTCPPorts = optional (hasAttr "daemon_port" cfg.config) cfg.config.daemon_port
> +        ++ optional cfg_web.enable cfg.web.port;
> +      allowedTCPPortRanges = optional (hasAttr "listen_ports" cfg.config) (listToRange cfg.config.listen_ports);
> +      allowedUDPPortRanges = optional (hasAttr "listen_ports" cfg.config) (listToRange cfg.config.listen_ports);

I just noticed, if the user has `openFirewall = true;` but doesn't specify any values in config, the firewall won't be opened, even though deluge assigns default values. So I think you should use 

```nix
{
  allowedTCPPorts = [ (cfg.config.daemon_port or 58846) ] ++ optional cfg_web.enable cfg.web.port;
}
```

and similarly for the others
