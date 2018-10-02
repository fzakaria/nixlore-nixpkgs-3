From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] initrd.network: support predictable interface names
Date: Tue, 02 Oct 2018 18:24:43 +0000
Message-ID: <47664.rc222061369@nixpkgs.nixlore.dev>
In-Reply-To: <47664.rc222061111@nixpkgs.nixlore.dev>
References: <47664@nixpkgs.nixlore.dev> <47664.rc222061111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47664#discussion_r222061369
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/initrd-network.nix b/nixos/modules/system/boot/initrd-network.nix
> @@ -76,6 +76,11 @@ in
>  
>      boot.initrd.kernelModules = [ "af_packet" ];
>  
> +    boot.initrd.extraUdevRulesCommands = mkIf config.networking.usePredictableInterfaceNames ''

This aligns more with the semantics of the option, but requires users to migrate.
