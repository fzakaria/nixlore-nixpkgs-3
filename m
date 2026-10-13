From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] linuxPackages.nvidiaPackages: build each driver in a scope, expose the userspace tools without a kernel
Date: Tue, 13 Oct 2026 15:37:09 +0000
Message-ID: <570177.rc4260726586@nixpkgs.nixlore.dev>
In-Reply-To: <570177.patch.818ad2ebe185@nixpkgs.nixlore.dev>
References: <570177@nixpkgs.nixlore.dev> <570177.patch.818ad2ebe185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570177#discussion_r4260726586
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261013153709.VPSWEZHZdKzuGiMoiNdIu83f3mkqJ0SgjsRisIFz-l8@z>

> diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
> @@ -248,7 +248,7 @@ rec {
>        "kernel-6.15.patch"
>        "kernel-6.17.patch"
>      ];
> -    broken = kernel.kernelAtLeast "6.18";
> +    brokenAbove = "6.18";

This might be confusing since it includes the listed version. Perhaps `brokenFrom` or `brokenStartingAt` is better
