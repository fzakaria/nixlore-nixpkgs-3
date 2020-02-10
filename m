From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Iodine: ipv6 support, updates, hardening, nixos test....
Date: Mon, 10 Feb 2020 00:53:35 +0000
Message-ID: <79120.rc376834050@nixpkgs.nixlore.dev>
In-Reply-To: <79120.rc374989745@nixpkgs.nixlore.dev>
References: <79120@nixpkgs.nixlore.dev> <79120.rc374989745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79120#discussion_r376834050
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iodine.nix b/nixos/modules/services/networking/iodine.nix
> @@ -9,6 +9,8 @@ let
>  
>    iodinedUser = "iodined";
>  
> +  /* is this path made unreadable by ProtectHome = true ? */
> +  isProtected = x: hasPrefix "/root" x || hasPrefix "/home" x;

ok.
