From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hardware.deviceTree: new module
Date: Wed, 15 May 2019 19:16:05 +0000
Message-ID: <60422.rc284410751@nixpkgs.nixlore.dev>
In-Reply-To: <60422.rc282442652@nixpkgs.nixlore.dev>
References: <60422@nixpkgs.nixlore.dev> <60422.rc282442652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60422#discussion_r284410751
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -159,6 +159,10 @@ in
>  
>    demoit = callPackage ../servers/demoit { };
>  
> +  deviceTree = callPackage ../os-specific/linux/device-tree {};

`deviceTree` is not a package, it currently only contains the `applyOverlays` attribute, which is for applying overlays to derivations containing device-tree files. Should this still be renamed?

`deviceTree_rpi` is a package, I will rename this to `device-tree_rpi` (to parallel `linux_rpi`) unless somebody suggests a better name.
