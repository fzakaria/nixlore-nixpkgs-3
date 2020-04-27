From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: clean up the useXFS option
Date: Mon, 27 Apr 2020 17:21:07 +0000
Message-ID: <86111.rc416001562@nixpkgs.nixlore.dev>
In-Reply-To: <86111.rc415961024@nixpkgs.nixlore.dev>
References: <86111@nixpkgs.nixlore.dev> <86111.rc415961024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86111#discussion_r416001562
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
> @@ -812,4 +812,8 @@ in
>  
>    };
>  
> +  imports = [
> +    (mkRemovedOptionModule ["services" "xserver" "useXFS" ]
> +     "Use services.xserver.fontPath instead of useXFS")
> +  ];

done
