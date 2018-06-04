From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zerotier module: add option to join networks and open port
Date: Mon, 04 Jun 2018 09:58:49 +0000
Message-ID: <41438.rc192686643@nixpkgs.nixlore.dev>
In-Reply-To: <41438.patch.7d85d56f2ad8@nixpkgs.nixlore.dev>
References: <41438@nixpkgs.nixlore.dev> <41438.patch.7d85d56f2ad8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41438#discussion_r192686643
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/zerotierone.nix b/nixos/modules/services/networking/zerotierone.nix
> @@ -38,6 +49,9 @@ in
>      # ZeroTier does not issue DHCP leases, but some strangers might...
>      networking.dhcpcd.denyInterfaces = [ "zt0" ];
>  
> +    # ZeroTier receives UDP transmissions on port 9993 by default
> +    networking.firewall.allowedUDPPorts = [ 9993 ];

We should first discuss this change here: https://github.com/NixOS/nixpkgs/pull/37949/files#r192686531
