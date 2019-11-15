From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dpdk: build with meson, odp-dpdk: -> 1.22.0.0
Date: Fri, 15 Nov 2019 17:05:30 +0000
Message-ID: <73186.rc346922850@nixpkgs.nixlore.dev>
In-Reply-To: <73186.patch.fe9d6cb8a72f@nixpkgs.nixlore.dev>
References: <73186@nixpkgs.nixlore.dev> <73186.patch.fe9d6cb8a72f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73186#discussion_r346922850
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/dpdk/default.nix b/pkgs/os-specific/linux/dpdk/default.nix
> @@ -1,54 +1,55 @@
> [...]
> -  RTE_KERNELDIR = if mod then "${kernel.dev}/lib/modules/${kver}/build" else "/var/empty";
> -  RTE_TARGET = "x86_64-native-linuxapp-gcc";
> -
> -  # we need sse3 instructions to build
> -  NIX_CFLAGS_COMPILE = [ "-msse3" ];
> -  hardeningDisable = [ "pic" ];
> +  nativeBuildInputs = [
> +    #cmake

```suggestion
```
