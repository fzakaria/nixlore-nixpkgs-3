From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kernel: fix cross compilation
Date: Mon, 15 Jan 2018 04:53:30 +0000
Message-ID: <33813.rc161430883@nixpkgs.nixlore.dev>
In-Reply-To: <33813.patch.7bb3a044be38@nixpkgs.nixlore.dev>
References: <33813@nixpkgs.nixlore.dev> <33813.patch.7bb3a044be38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33813#discussion_r161430883
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
> @@ -122,22 +114,17 @@ let
> [...]
>  
> -  nativeDrv = lib.addPassthru kernel.nativeDrv passthru;
> -
> -  crossDrv = lib.addPassthru kernel.crossDrv passthru;
> +  #configWithPlatform = kernelPlatform: import ./common-config.nix
> +  #  { inherit stdenv version kernelPlatform extraConfig;
> +  #    features = passthru.features; # Ensure we know of all extra patches, etc.
> +  #  };

leftover
