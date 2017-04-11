From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Platform normalization
Date: Tue, 11 Apr 2017 15:54:33 +0000
Message-ID: <24610.rc110941616@nixpkgs.nixlore.dev>
In-Reply-To: <24610.patch.8c99aab3ea4a@nixpkgs.nixlore.dev>
References: <24610@nixpkgs.nixlore.dev> <24610.patch.8c99aab3ea4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24610#discussion_r110941616
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -26,101 +25,143 @@ rec {
> [...]
> -    arch ? architectures.pc,
> -    kernel ? kernels.linux,
> -    name ? "${cpu.name}-${arch.name}-${kernel.name}"
> -  }: setType "system" {
> -    inherit name cpu arch kernel;
> +    && isVendor  x.vendor
> +    && isKernel  x.kernel
> +    && isAbi     x.abi;

Same here for `isSystem`.
