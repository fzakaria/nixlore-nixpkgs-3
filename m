From: "zx2c4" <zx2c4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: 0.0.20161209 -> 0.0.20161218
Date: Mon, 19 Dec 2016 12:37:40 +0000
Message-ID: <21277.rc93023294@nixpkgs.nixlore.dev>
In-Reply-To: <21277.patch.9522e59a3b5f@nixpkgs.nixlore.dev>
References: <21277@nixpkgs.nixlore.dev> <21277.patch.9522e59a3b5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21277#discussion_r93023294
X-GitHub-Login: zx2c4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11213,7 +11213,9 @@ in
>        virtualbox = pkgs.virtualboxHardened;
>      };
>  
> -    wireguard = callPackage ../os-specific/linux/wireguard { };
> +    # kept for backwards compatibility with nixos 16.03
> +    wireguard_0_0_20161209 = callPackage ../os-specific/linux/wireguard/0.0.20161209.nix { };

No no no no no
