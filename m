From: "bricewge" <bricewge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/deluge: add autFile, config and port options
Date: Sat, 25 May 2019 08:30:55 +0000
Message-ID: <58552.rc287555815@nixpkgs.nixlore.dev>
In-Reply-To: <58552.rc287513877@nixpkgs.nixlore.dev>
References: <58552@nixpkgs.nixlore.dev> <58552.rc287513877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58552#discussion_r287555815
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

Good catch, that's one stupid security hole I didn't thought trough...

Even if the web interface port isn't open when the default password is in use the password can be MiTM since I didn't added the possibility to configure the SSL files. With that in mind and the fact
that web UI can be used to connect to a remote server it doesn't make sense to open it's port ever.
I think `deluge-web` should only be seen as any other deluge client interface like `deluge-console` and `deluge-gtk`.
