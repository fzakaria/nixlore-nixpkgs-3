From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Platform normalization
Date: Mon, 17 Apr 2017 19:45:25 +0000
Message-ID: <24610.rc111805790@nixpkgs.nixlore.dev>
In-Reply-To: <24610.rc110941616@nixpkgs.nixlore.dev>
References: <24610@nixpkgs.nixlore.dev> <24610.rc110941616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24610#discussion_r111805790
X-GitHub-Login: Ericson2314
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

Done
