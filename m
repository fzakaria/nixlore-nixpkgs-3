From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnetCorePackages.dotnet_{10..11}.vmr: use system libraries
Date: Sat, 19 Dec 2026 19:14:33 +0000
Message-ID: <603906.rc4989520265@nixpkgs.nixlore.dev>
In-Reply-To: <603906.patch.f5d25132df2b@nixpkgs.nixlore.dev>
References: <603906@nixpkgs.nixlore.dev> <603906.patch.f5d25132df2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603906#discussion_r4989520265
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219191433.vPWWaJRsQhMBETF3tZjtEwXVTSDLrnXH5x-tQsaJxQQ@z>

> diff --git a/pkgs/development/compilers/dotnet/source/vmr.nix b/pkgs/development/compilers/dotnet/source/vmr.nix
> @@ -513,7 +523,7 @@ stdenv.mkDerivation {
>    ]
>    ++ lib.optionals (lib.versionAtLeast version "10" && hasRuntime) [
>      "--with-system-libs"
> -    "brotli"
> +    "all"

`all` means NativeAOT on .NET 11 now links against `-lzstd`, but we only add a library search path for Brotli. Could we do the same for zlib and zstd, or stick to `brotli+libunwind+rapidjson`?
