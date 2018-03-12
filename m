From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi: add `theme` option
Date: Mon, 12 Mar 2018 13:45:50 +0000
Message-ID: <36785.rc173800634@nixpkgs.nixlore.dev>
In-Reply-To: <36785.patch.26a4e02e956e@nixpkgs.nixlore.dev>
References: <36785@nixpkgs.nixlore.dev> <36785.patch.26a4e02e956e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36785#discussion_r173800634
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17335,7 +17335,8 @@ with pkgs;
>  
>    rkt = callPackage ../applications/virtualization/rkt { };
>  
> -  rofi = callPackage ../applications/misc/rofi { };
> +  rofi_unwrapped = callPackage ../applications/misc/rofi { };

should be named `rofi-unwrapped` to be consistent with how others are naming
