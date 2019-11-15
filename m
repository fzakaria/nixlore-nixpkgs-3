From: "magenbluten" <magenbluten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dpdk: build with meson, odp-dpdk: -> 1.22.0.0
Date: Fri, 15 Nov 2019 14:28:06 +0000
Message-ID: <73186.rc346847530@nixpkgs.nixlore.dev>
In-Reply-To: <73186.rc344636193@nixpkgs.nixlore.dev>
References: <73186@nixpkgs.nixlore.dev> <73186.rc344636193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73186#discussion_r346847530
X-GitHub-Login: magenbluten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/dpdk/default.nix b/pkgs/os-specific/linux/dpdk/default.nix
> @@ -1,54 +1,38 @@
> [...]
> -    "kerneldir=$(kmod)/lib/modules/${kver}"
> -  ];
> +  mesonFlags = [
> +    "-Denable_docs=true"
> +    "-Denable_kmods=${if kernel != null then "true" else "false"}"
> +  ]
> +  ++ lib.optional (shared == false) [ "-Ddefault_library=static" ]
> +  ++ lib.optional stdenv.isx86_64 "-Dmachine=nehalem"

erm. i have a cusom dpdk package with full optimizations ( -mavx512f etc ). so actually i don't care about this package that much anymore. dpdk and it's perfomance rely heavily on compiler optimizations and architecture specific settings. so unless, one day, they have a fat binary like in hyperscan, i have to use a local package then.
