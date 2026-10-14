From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] linuxPackages.nvidiaPackages: build each driver in a scope, expose the userspace tools without a kernel
Date: Wed, 14 Oct 2026 02:02:57 +0000
Message-ID: <570177.rc4266010011@nixpkgs.nixlore.dev>
In-Reply-To: <570177.rc4260726586@nixpkgs.nixlore.dev>
References: <570177@nixpkgs.nixlore.dev> <570177.rc4260726586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570177#discussion_r4266010011
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261014020257.VWGYkYA_XLanGSV2gG92ne8KcZBYPFBHn4BzImlMw1E@z>

> diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
> @@ -248,7 +248,7 @@ rec {
>        "kernel-6.15.patch"
>        "kernel-6.17.patch"
>      ];
> -    broken = kernel.kernelAtLeast "6.18";
> +    brokenAbove = "6.18";

Renamed to `brokenFrom`.
