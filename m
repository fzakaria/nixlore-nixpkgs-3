From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/boot: add option to disable initrd
Date: Sat, 15 Feb 2020 11:28:16 +0000
Message-ID: <80114.rc379826018@nixpkgs.nixlore.dev>
In-Reply-To: <80114.rc379515340@nixpkgs.nixlore.dev>
References: <80114@nixpkgs.nixlore.dev> <80114.rc379515340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80114#discussion_r379826018
X-GitHub-Login: rnhmjoj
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

I've split the the configuration in two sections and used `mkMerge`. I'm not so sure if this is 100% correct.
