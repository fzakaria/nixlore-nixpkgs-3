From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rdma-core: fix rxe_cfg and platforms flags
Date: Tue, 30 Jan 2018 22:57:46 +0000
Message-ID: <34407.rc164905459@nixpkgs.nixlore.dev>
In-Reply-To: <34407.rc164683388@nixpkgs.nixlore.dev>
References: <34407@nixpkgs.nixlore.dev> <34407.rc164683388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34407#discussion_r164905459
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rdma-core/default.nix b/pkgs/os-specific/linux/rdma-core/default.nix
> @@ -16,16 +16,20 @@ in stdenv.mkDerivation {
> [...]
> -  buildInputs = [ libnl ethtool libudev python perl ];
> +  buildInputs = [ libnl ethtool nettools libudev python perl ];
>  
> -  postFixup = ''
> -    substituteInPlace $out/bin/rxe_cfg --replace ethtool "${ethtool}/bin/ethtool"
> +  postPatch = ''
> +    substituteInPlace providers/rxe/rxe_cfg.in \
> +      --replace '@CMAKE_INSTALL_FULL_SHAREDSTATEDIR@' '/run' \

OK I see. I guess the problem is a different one here. The script uses `SHAREDSTATEDIR`, which ends up being PREFIX/com (this seems to be an odd choice to me). If it would use `CMAKE_INSTALL_RUNDIR`, then I guess your suggestions should work.

The reason I need to patch that is the following: rxe_cfg lets one choice if the config should be made persistent or not. Even when I select `-n` (no persistent) it still performs `touch` on the config file (which fails on a location in the nix store). From a nixos perspective the persistent choice should be made through a module. That's why I chose to set this path to /run.
