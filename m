From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bind: add cfg options for listen-on and listen-on-v6.
Date: Fri, 09 Jun 2017 00:52:23 +0000
Message-ID: <26430.rc121030150@nixpkgs.nixlore.dev>
In-Reply-To: <26430.patch.e13af4ec08c2@nixpkgs.nixlore.dev>
References: <26430@nixpkgs.nixlore.dev> <26430.patch.e13af4ec08c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26430#discussion_r121030150
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bind.nix b/nixos/modules/services/networking/bind.nix
> @@ -96,6 +96,20 @@ in
>          ";
>        };
>  
> +      listenOn = mkOption {
> +        default = ["any"];

We need a ```type``` in here as well as below.
