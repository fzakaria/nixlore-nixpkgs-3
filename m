From: "magenbluten" <magenbluten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dpdk: build with meson, odp-dpdk: -> 1.22.0.0
Date: Mon, 11 Nov 2019 10:03:00 +0000
Message-ID: <73186.rc344636193@nixpkgs.nixlore.dev>
In-Reply-To: <73186.patch.fe9d6cb8a72f@nixpkgs.nixlore.dev>
References: <73186@nixpkgs.nixlore.dev> <73186.patch.fe9d6cb8a72f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73186#discussion_r344636193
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

do you think it is possible to make this configurable for the package? i might want to have avx512 support and maybe override the package then... (so that we can get -march=native -mtune=native -maxv512)
