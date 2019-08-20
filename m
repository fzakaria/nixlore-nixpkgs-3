From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] boot.kernelPackages: check for conflicts
Date: Tue, 20 Aug 2019 21:22:49 +0000
Message-ID: <58207.rc315909559@nixpkgs.nixlore.dev>
In-Reply-To: <58207.rc268458132@nixpkgs.nixlore.dev>
References: <58207@nixpkgs.nixlore.dev> <58207.rc268458132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58207#discussion_r315909559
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

After this update an errors:
```
error: The option `boot.kernelPackages' has conflicting definitions, in `/home/user/works/src-nix/nixpkgs/nixos/modules/profiles/hardened.nix' and `/home/user/works/nixops/config-defs/core.nix'.
```
Use this configuration:
```
  boot = mkDefault {
    kernelPackages = pkgs.linuxPackages_5_2_hardened;
    loader.grub.enable = true;
    loader.grub.version = 2;
    cleanTmpDir = true;
    tmpOnTmpfs = false;
  };
```
