From: "dguibert" <dguibert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] networkd: don't managed interfaces set up by script
Date: Wed, 18 Sep 2019 07:41:08 +0000
Message-ID: <48811.rc325525364@nixpkgs.nixlore.dev>
In-Reply-To: <48811.rc316197020@nixpkgs.nixlore.dev>
References: <48811@nixpkgs.nixlore.dev> <48811.rc316197020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48811#discussion_r325525364
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/zerotierone.nix b/nixos/modules/services/networking/zerotierone.nix
> @@ -57,6 +57,7 @@ in
>  
>      # ZeroTier does not issue DHCP leases, but some strangers might...
>      networking.dhcpcd.denyInterfaces = [ "zt*" ];
> +    networking.notNetworkdManagedInterfaces = "zt*";

Ok, done and rebased with current master to avoid conflicts.
