From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libturbojpeg: init at 2.0.4
Date: Sat, 04 Apr 2020 20:07:14 +0000
Message-ID: <84269.rc403511278@nixpkgs.nixlore.dev>
In-Reply-To: <84269.patch.e7400c6b26ff@nixpkgs.nixlore.dev>
References: <84269@nixpkgs.nixlore.dev> <84269.patch.e7400c6b26ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84269#discussion_r403511278
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libturbojpeg/default.nix b/pkgs/development/libraries/libturbojpeg/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  nativeBuildInputs = [ cmake nasm ];
> +
> +  buildInputs = [];
> +
> +  meta = with stdenv.lib; {
> +    description = "libjpeg-turbo is a JPEG image codec that uses SIMD instructions (MMX, SSE2, AVX2, NEON, AltiVec) to accelerate baseline JPEG compression and decompression on x86, x86-64, ARM, and PowerPC systems, as well as progressive JPEG compression on x86 and x86-64 systems.";
> +    inherit (src.meta) homepage;
> +    license     = [ licenses.ijg license.bsd3 license.zlib ];

```suggestion
    license     = [ licenses.ijg licenses.bsd3 licenses.zlib ];
```

2 characters short of a successful eval :P
