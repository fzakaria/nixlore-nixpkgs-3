From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dpdk: build with meson, odp-dpdk: -> 1.22.0.0
Date: Mon, 11 Nov 2019 12:48:13 +0000
Message-ID: <73186.rc344695535@nixpkgs.nixlore.dev>
In-Reply-To: <73186.rc344636193@nixpkgs.nixlore.dev>
References: <73186@nixpkgs.nixlore.dev> <73186.rc344636193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73186#discussion_r344695535
X-GitHub-Login: flokli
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

I we could make what's passed at `-Dmachine=` configurable, or users can always override `mesonFlags`. What did you mean?

I would advice against `native` though, for reproducibility.
