From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hardware.deviceTree: new module
Date: Mon, 29 Apr 2019 23:18:38 +0000
Message-ID: <60422.rc279573328@nixpkgs.nixlore.dev>
In-Reply-To: <60422.patch.28cf80acf8ef@nixpkgs.nixlore.dev>
References: <60422@nixpkgs.nixlore.dev> <60422.patch.28cf80acf8ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60422#discussion_r279573328
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -159,6 +159,8 @@ in
>  
>    demoit = callPackage ../servers/demoit { };
>  
> +  deviceTree = callPackage ../os-specific/linux/device-tree.nix {};

I don't know what's the better implementation for the "API" in `all-packages.nix` for providing device trees.

I'm thinking that yes, helpers like `applyOverlays` is fine under `deviceTree`, but thinking that the raspberry pi blobs (and possibly others in the future) shouldn't be found under that name. Just like we don't have `linux.v4_4` but `linux_4_4`. `raspberryPiDtbs` and `raspberryPiOverlays` might be better names, but suggestions welcome.
