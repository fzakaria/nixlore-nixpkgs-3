From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] boot.kernelPackages: check for conflicts
Date: Sun, 24 Mar 2019 22:59:57 +0000
Message-ID: <58207.rc268458132@nixpkgs.nixlore.dev>
In-Reply-To: <58207.patch.2da1ad60a8cc@nixpkgs.nixlore.dev>
References: <58207@nixpkgs.nixlore.dev> <58207.patch.2da1ad60a8cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58207#discussion_r268458132
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
> @@ -36,6 +36,7 @@ in
>  
>      boot.kernelPackages = mkOption {
>        default = pkgs.linuxPackages;
> +      type = types.unspecified // { merge = mergeEqualOption; };

I feel like this might give some odd error messages, because in order for Nix to be able to know whether two sets are equal, it needs to fully evaluate them, which could evaluate all packages, which could fail because some of them are broken or so. I haven't tested anything though.
