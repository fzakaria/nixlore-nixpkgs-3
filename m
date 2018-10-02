From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Minor initrd improvements
Date: Tue, 02 Oct 2018 16:31:13 +0000
Message-ID: <47665.rc222023047@nixpkgs.nixlore.dev>
In-Reply-To: <47665.patch.215c91d79e82@nixpkgs.nixlore.dev>
References: <47665@nixpkgs.nixlore.dev> <47665.patch.215c91d79e82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47665#discussion_r222023047
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/initrd-network.nix b/nixos/modules/system/boot/initrd-network.nix
> @@ -45,7 +45,8 @@ in
>          is acquired using DHCP.
> 
>          You should add the module(s) required for your network card to
> -        boot.initrd.availableKernelModules. lspci -v -s &lt;ethernet controller&gt;
> +        boot.initrd.availableKernelModules.
> +        <literal>lspci -v | grep -iA8 'network\|ethernet'</literal>

I am not used to the doc but shouldn't it be `<command>` instead ?
