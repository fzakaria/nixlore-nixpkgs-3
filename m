From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: nixos-generate-config: document all the common things
Date: Fri, 09 Mar 2018 19:40:49 +0000
Message-ID: <36274.rc173548385@nixpkgs.nixlore.dev>
In-Reply-To: <36274.patch.8f3724ad2d4b@nixpkgs.nixlore.dev>
References: <36274@nixpkgs.nixlore.dev> <36274.patch.8f3724ad2d4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36274#discussion_r173548385
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
> @@ -595,41 +655,172 @@ sub multiLineList {
> [...]
> +  #
> +  # For older NVIDIA GPUs you can use the following.
> +  #
> +  # services.xserver.videoDrivers = [ "nvidiaLegacy340" ];
> +  # or
> +  # services.xserver.videoDrivers = [ "nvidiaLegacy304" ];
> +  # or
> +  # services.xserver.videoDrivers = [ "nvidiaLegacy173" ];

All of this should be detected automatically and emitted in `hardware-configuration.nix`.
