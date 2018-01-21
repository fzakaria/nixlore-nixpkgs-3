From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] initrd-network: Document the need for modules
Date: Sun, 21 Jan 2018 23:41:01 +0000
Message-ID: <34112.rc162830062@nixpkgs.nixlore.dev>
In-Reply-To: <34112.patch.5c5259d68df6@nixpkgs.nixlore.dev>
References: <34112@nixpkgs.nixlore.dev> <34112.patch.5c5259d68df6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34112#discussion_r162830062
X-GitHub-Login: mdorman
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

<ethernet controller> isn't proper markup, this breaks the build.
