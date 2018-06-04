From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zerotier module: add option to join network and open port
Date: Mon, 04 Jun 2018 09:58:22 +0000
Message-ID: <37949.rc192686531@nixpkgs.nixlore.dev>
In-Reply-To: <37949.patch.4c17ecae8d95@nixpkgs.nixlore.dev>
References: <37949@nixpkgs.nixlore.dev> <37949.patch.4c17ecae8d95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37949#discussion_r192686531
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

We do not open firewall ports by default except for ssh. I am not sure if should make an exception here.
