From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager: allow `iwd` as Wi-Fi backend
Date: Thu, 27 Dec 2018 18:29:44 +0000
Message-ID: <51803.rc244203957@nixpkgs.nixlore.dev>
In-Reply-To: <51803.patch.353a2b879a5e@nixpkgs.nixlore.dev>
References: <51803@nixpkgs.nixlore.dev> <51803.patch.353a2b879a5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51803#discussion_r244203957
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -34,6 +34,8 @@ let
>  
>      [device]
>      wifi.scan-rand-mac-address=${if cfg.wifi.scanRandMacAddress then "yes" else "no"}
> +    ${optionalString (cfg.wifi.backend != null)
> +      ''wifi.backend=${cfg.wifi.backend}''}

As far as I can see, `backend` is never `null`, so this can be simplified.
