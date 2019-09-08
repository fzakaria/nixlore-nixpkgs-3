From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Various: Add support for raspberry pi 4.
Date: Sun, 08 Sep 2019 03:59:28 +0000
Message-ID: <68265.rc321990850@nixpkgs.nixlore.dev>
In-Reply-To: <68265.patch.cc5baf2d8671@nixpkgs.nixlore.dev>
References: <68265@nixpkgs.nixlore.dev> <68265.patch.cc5baf2d8671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68265#discussion_r321990850
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15692,10 +15692,39 @@ in
> [...]
> +  };
> +
> +  linux_rpi1 = callPackage ../os-specific/linux/kernel/linux-rpi.nix {
> +    kernelPatches = with kernelPatches; [
> +      bridge_stp_helper
> +    ];
> +    rpiVersion = 1;
> +  };

What difference is there between the rpi0 and rpi1 kernel builds? AFAICT it's both using the same defconfig. It might be better to have the linux_rpi0 attribute be a full and proper alias to the rpi1, if it is expected that it would confuse users not to have a "0" one.
