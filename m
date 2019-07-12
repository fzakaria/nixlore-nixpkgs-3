From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waifu2x-converter-cpp: 5.2.4 -> 5.3 + OpenCL support
Date: Fri, 12 Jul 2019 16:16:15 +0000
Message-ID: <64345.rc303053135@nixpkgs.nixlore.dev>
In-Reply-To: <64345.patch.4dc23bd77082@nixpkgs.nixlore.dev>
References: <64345@nixpkgs.nixlore.dev> <64345.patch.4dc23bd77082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64345#discussion_r303053135
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/waifu2x-converter-cpp/default.nix b/pkgs/tools/graphics/waifu2x-converter-cpp/default.nix
> @@ -1,34 +1,64 @@
> [...]
> +
> +, cmake
> +, cudatoolkit
> +, ocl-icd
> +, opencl-headers
> +, opencv3
> +, pkgconfig
> +, waifu2x-converter-cpp

Wouldn't it be better to pass `doCheck` as an option instead of this kind of self reference?
Like here: https://github.com/NixOS/nixpkgs/blob/157d56d311aacbbcc8191a7c6ec0fda155b5fea9/pkgs/development/libraries/glib/default.nix#L8
