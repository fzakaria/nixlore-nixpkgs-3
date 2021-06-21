From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nvidia: prime render offload
Date: Mon, 21 Jun 2021 17:15:18 +0000
Message-ID: <66601.rc655566378@nixpkgs.nixlore.dev>
In-Reply-To: <66601.rc655008112@nixpkgs.nixlore.dev>
References: <66601@nixpkgs.nixlore.dev> <66601.rc655008112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66601#discussion_r655566378
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -34,26 +34,57 @@ let
> [...]
> +      example = "PCI:0:2:0";
> +      description = ''
> +        Bus ID of the Intel GPU. You can find it using lspci; for example if lspci
> +        shows the Intel GPU at "00:02.0", set this option to "PCI:0:2:0".
> +      '';
> +    };
> +
> +    hardware.nvidia.prime.sync.enable = mkOption {

Yes `prime.sync` refers to PRIME Synchronization. It was previously put as `optimus_prime` https://github.com/NixOS/nixpkgs/pull/66601/files#diff-28ea4da3a9a595f8bd1a37a555c229f998f3a11b0715ebc5842ba266384eba73L55 as why the section has two different versions.
