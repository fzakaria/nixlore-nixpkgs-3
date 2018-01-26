From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] otter-browser: init at 0.9.94
Date: Fri, 26 Jan 2018 00:53:29 +0000
Message-ID: <34275.rc164011333@nixpkgs.nixlore.dev>
In-Reply-To: <34275.patch.49d4e6c01875@nixpkgs.nixlore.dev>
References: <34275@nixpkgs.nixlore.dev> <34275.patch.49d4e6c01875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34275#discussion_r164011333
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4780,6 +4780,8 @@ with pkgs;
>  
>    staruml = callPackage ../tools/misc/staruml { inherit (gnome2) GConf; libgcrypt = libgcrypt_1_5; };
>  
> +  otter-browser = callPackage ../applications/networking/browsers/otter {};

Better use `qt5.callPackage` and specify the dependencies as arguments of your derivation.
