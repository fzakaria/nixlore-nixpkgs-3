From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/boot: add option to disable initrd
Date: Fri, 14 Feb 2020 16:10:03 +0000
Message-ID: <80114.rc379515340@nixpkgs.nixlore.dev>
In-Reply-To: <80114.patch.dea79b56f721@nixpkgs.nixlore.dev>
References: <80114@nixpkgs.nixlore.dev> <80114.patch.dea79b56f721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80114#discussion_r379515340
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
> @@ -187,7 +187,7 @@ in
>  
>    ###### implementation
>  
> -  config = mkIf (!config.boot.isContainer) {
> +  config = mkIf config.boot.initrd.enable {

is there any particular need to disable this config based on `boot.initrd.enable`? Everything related to initrd will be disabled in that case, why disable rest?

For example, `system.build.kernel`, `boot.kernelParams`, `hardware.firmware` are irrelevant to initrd, right?

cc also @acertain to explain usecase.
