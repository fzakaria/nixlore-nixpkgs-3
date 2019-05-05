From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/networking/wg-quick Add wg-quick options support
Date: Sun, 05 May 2019 13:52:38 +0000
Message-ID: <53043.rc281022839@nixpkgs.nixlore.dev>
In-Reply-To: <53043.rc280134305@nixpkgs.nixlore.dev>
References: <53043@nixpkgs.nixlore.dev> <53043.rc280134305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53043#discussion_r281022839
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wg-quick.nix b/nixos/modules/services/networking/wg-quick.nix
> @@ -0,0 +1,312 @@
> [...]
> +  ###### implementation
> +
> +  config = mkIf (cfg.interfaces != {}) {
> +    boot.extraModulePackages = [ kernel.wireguard ];
> +    environment.systemPackages = [ pkgs.wireguard-tools ];
> +    # This is forced to false for now because the default "--validmark" rpfilter we apply on reverse path filtering
> +    # breaks the wg-quick routing because wireguard packets leave with a fwmark from wireguard.
> +    networking.firewall.checkReversePath = false;

I'd like to request @fpletz opinion on this :
is it something we should keep as-is for the next release?
