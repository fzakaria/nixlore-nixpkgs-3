From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] btpd: init at 0.16, add module
Date: Tue, 14 May 2019 01:12:43 +0000
Message-ID: <56279.rc283592956@nixpkgs.nixlore.dev>
In-Reply-To: <56279.patch.9a02d34287bf@nixpkgs.nixlore.dev>
References: <56279@nixpkgs.nixlore.dev> <56279.patch.9a02d34287bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56279#discussion_r283592956
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/btpd.nix b/nixos/modules/services/torrent/btpd.nix
> @@ -0,0 +1,171 @@
> [...]
> +              ${optionalString (cfg.bandwidthLimitOut != 0) "--bw-out ${toString cfg.bandwidthLimitOut}"} \
> +              ${optionalString cfg.emptyStart "--empty-start"} \
> +              ${optionalString (cfg.ipcPermission != 0600) "--ipcprot ${toString cfg.ipcPermission}"} \
> +              ${optionalString (cfg.maxPeers != 0) "--max-peers ${toString cfg.maxPeers}"} \
> +              ${optionalString (cfg.maxUploads != -2) "--max-uploads ${toString cfg.maxUploads}"} \
> +              ${optionalString (cfg.address != null) "--ip ${cfg.address}"} \
> +              ${optionalString (cfg.port != 6681) "--port ${toString cfg.port}"} \
> +              ${optionalString (cfg.prealloc != 2048) "--prealloc ${toString cfg.prealloc}"}

You shouldn't condition all these options on their defaults, because this duplicates the already-hardcoded defaults, so if they ever get changed, it's easy to miss here. There's no harm in passing these arguments explicit where it works (e.g. it doesn't work for `address` because no value is a different behavior from any value).
