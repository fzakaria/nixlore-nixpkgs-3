From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] boot.kernelPackages: check for conflicts
Date: Wed, 21 Aug 2019 04:25:41 +0000
Message-ID: <58207.rc315993794@nixpkgs.nixlore.dev>
In-Reply-To: <58207.rc268458132@nixpkgs.nixlore.dev>
References: <58207@nixpkgs.nixlore.dev> <58207.rc268458132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58207#discussion_r315993794
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
> @@ -36,6 +36,7 @@ in
>  
>      boot.kernelPackages = mkOption {
>        default = pkgs.linuxPackages;
> +      type = types.unspecified // { merge = mergeEqualOption; };

My nixops configuration. Used for multiple remote systems.
