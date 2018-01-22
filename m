From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] initrd-network: Document the need for modules
Date: Mon, 22 Jan 2018 00:02:17 +0000
Message-ID: <34112.rc162830776@nixpkgs.nixlore.dev>
In-Reply-To: <34112.rc162830062@nixpkgs.nixlore.dev>
References: <34112@nixpkgs.nixlore.dev> <34112.rc162830062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34112#discussion_r162830776
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/initrd-network.nix b/nixos/modules/system/boot/initrd-network.nix
> @@ -40,6 +40,10 @@ in
>          kernel documentation</link>.  Otherwise, if
>          <option>networking.useDHCP</option> is enabled, an IP address
>          is acquired using DHCP.
> +
> +        You should add the module(s) required for your network card to
> +        boot.initrd.availableKernelModules. lspci -v -s <ethernet controller>

fixed in a1e2f2a3390dcbad439e7cebc8e4fdf4e97f2b20
