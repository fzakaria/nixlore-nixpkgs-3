From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Minor initrd improvements
Date: Tue, 02 Oct 2018 16:33:36 +0000
Message-ID: <47665.rc222023795@nixpkgs.nixlore.dev>
In-Reply-To: <47665.rc222023047@nixpkgs.nixlore.dev>
References: <47665@nixpkgs.nixlore.dev> <47665.rc222023047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47665#discussion_r222023795
X-GitHub-Login: erikarvstedt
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

Be what? :relaxed:
