From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netbird: keep routes and routing policy rules under systemd-networkd
Date: Sun, 27 Dec 2026 09:43:35 +0000
Message-ID: <605664.rc5065588150@nixpkgs.nixlore.dev>
In-Reply-To: <605664.patch.2a55de04bd90@nixpkgs.nixlore.dev>
References: <605664@nixpkgs.nixlore.dev> <605664.patch.2a55de04bd90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605664#discussion_r5065588150
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227094335.jWpO3XmzwHfi98rpnghHPfNMzabXktYijCuSH8GcGGE@z>

> diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
> @@ -571,6 +571,11 @@ in
>          )
>        );
>  
> +      # Prevent networkd from clearing NetBird's routing policy rules, as `netbird service install` does.
> +      systemd.network.config.networkConfig = mkIf config.networking.useNetworkd {

That's the wrong condition, it should probably be unconditional really.
