From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] btpd: init at 0.16, add module
Date: Sat, 13 Jul 2019 01:02:22 +0000
Message-ID: <56279.rc303185170@nixpkgs.nixlore.dev>
In-Reply-To: <56279.patch.9a02d34287bf@nixpkgs.nixlore.dev>
References: <56279@nixpkgs.nixlore.dev> <56279.patch.9a02d34287bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56279#discussion_r303185170
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/btpd.nix b/nixos/modules/services/torrent/btpd.nix
> @@ -0,0 +1,191 @@
> [...]
> +      serviceConfig = {
> +        User = cfg.user;
> +        Group = cfg.group;
> +        StateDirectory = mkIf (cfg.dataDir == "/var/lib/btpd") [ "btpd" ];
> +        ExecStart = ''
> +          ${pkgs.btpd}/bin/btpd \
> +              --no-daemon \
> +              -d ${escapeShellArg cfg.dataDir} \

You should probably ensure this directory exists. As suggested `systemd.tmpfiles.rules` would be the appropriate way to do so.
