From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Minor initrd improvements
Date: Tue, 02 Oct 2018 17:03:24 +0000
Message-ID: <47665.rc222033772@nixpkgs.nixlore.dev>
In-Reply-To: <47665.rc222023047@nixpkgs.nixlore.dev>
References: <47665@nixpkgs.nixlore.dev> <47665.rc222023047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47665#discussion_r222033772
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

After a closer look it seems that NixOS docs and descriptions mostly use `<literal>` for complex shell commands:
```
nixpkgs=$(nix eval --raw '(builtins.fetchTarball { url = https://nixos.org/channels/nixos-unstable/nixexprs.tar.xz; })')
grep -r '<literal>.*|' $nixpkgs
# vs
grep -r '<command>.*|' $nixpkgs
```
(The formatting is also nicer in the html output :cat:)
I've reverted the change.
