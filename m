From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager: include option for iwd backend
Date: Tue, 23 Oct 2018 12:53:52 +0000
Message-ID: <48851.rc227375236@nixpkgs.nixlore.dev>
In-Reply-To: <48851.patch.0e49fa94a30b@nixpkgs.nixlore.dev>
References: <48851@nixpkgs.nixlore.dev> <48851.patch.0e49fa94a30b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48851#discussion_r227375236
X-GitHub-Login: Mic92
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

Is the iwd backend enabled at the moment in network manager? https://github.com/NixOS/nixpkgs/issues/45762
