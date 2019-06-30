From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/synapse-bt: init
Date: Sun, 30 Jun 2019 04:22:39 +0000
Message-ID: <63916.rc298817656@nixpkgs.nixlore.dev>
In-Reply-To: <63916.patch.1da1d3097939@nixpkgs.nixlore.dev>
References: <63916@nixpkgs.nixlore.dev> <63916.patch.1da1d3097939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63916#discussion_r298817656
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/synapse-bt.nix b/nixos/modules/services/torrent/synapse-bt.nix
> @@ -0,0 +1,115 @@
> [...]
> +    systemd.services.synapse-bt = {
> +      description = "Synapse BitTorrent daemon";
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" ];
> +      serviceConfig = {
> +        User = cfg.user;
> +        Group = cfg.group;
> +        ExecStartPre = mkIf (cfg.extraConfigPath != null) ''

Is there a reason to use `ExecStartPre` instead of `preStart`?
