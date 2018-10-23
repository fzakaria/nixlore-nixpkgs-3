From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager: include option for iwd backend
Date: Tue, 23 Oct 2018 21:02:20 +0000
Message-ID: <48851.rc227563058@nixpkgs.nixlore.dev>
In-Reply-To: <48851.rc227375236@nixpkgs.nixlore.dev>
References: <48851@nixpkgs.nixlore.dev> <48851.rc227375236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48851#discussion_r227563058
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -34,6 +34,8 @@ let
>  
>      [device]
>      wifi.scan-rand-mac-address=${if cfg.wifi.scanRandMacAddress then "yes" else "no"}
> +    ${optionalString (cfg.backend == "iwd")
> +      ''wifi.backend=iwd''}

No, pretty sure the default is wpa_supplicant, tried removing those lines and couldn't reconnect afterwards.
