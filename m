From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: hardware.nvidia.package option for selecting nvidia package
Date: Tue, 08 Jan 2019 15:03:31 +0000
Message-ID: <49703.rc246027962@nixpkgs.nixlore.dev>
In-Reply-To: <49703.rc234380781@nixpkgs.nixlore.dev>
References: <49703@nixpkgs.nixlore.dev> <49703.rc234380781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49703#discussion_r246027962
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -96,6 +78,16 @@ in
>          shows the Intel GPU at "00:02.0", set this option to "PCI:0:2:0".
>        '';
>      };
> +
> +    hardware.nvidia.package = lib.mkOption {
> +      type = lib.types.package;

Huh why? I know some people don't like `with`, but either we use it for the whole file or not at all. I wouldn't mind either, but this mixed style is odd.
