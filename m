From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: hardware.nvidia.package option for selecting nvidia package
Date: Tue, 08 Jan 2019 02:55:31 +0000
Message-ID: <49703.rc245864605@nixpkgs.nixlore.dev>
In-Reply-To: <49703.rc234380781@nixpkgs.nixlore.dev>
References: <49703@nixpkgs.nixlore.dev> <49703.rc234380781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49703#discussion_r245864605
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

This was not addressed, but it's just a nitpick. What I meant is that you can replace `type = lib.types.package` with `type = types.package`
