From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] networkd: don't managed interfaces set up by script
Date: Wed, 21 Aug 2019 13:53:04 +0000
Message-ID: <48811.rc316197020@nixpkgs.nixlore.dev>
In-Reply-To: <48811.patch.e3d3d44707de@nixpkgs.nixlore.dev>
References: <48811@nixpkgs.nixlore.dev> <48811.patch.e3d3d44707de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48811#discussion_r316197020
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/zerotierone.nix b/nixos/modules/services/networking/zerotierone.nix
> @@ -57,6 +57,7 @@ in
>  
>      # ZeroTier does not issue DHCP leases, but some strangers might...
>      networking.dhcpcd.denyInterfaces = [ "zt*" ];
> +    networking.notNetworkdManagedInterfaces = "zt*";

how do adresses appear on these interfaces? Is that all managed by the zerotierone daemon, or would there be a usecase where I'd do that with networkd? In that case, maybe add just a `mkDefault` here…
