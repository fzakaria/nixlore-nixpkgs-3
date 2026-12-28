From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libretro.pcsx2: switch to libretro/parallel-ps2, enable on aarch64 and darwin
Date: Mon, 28 Dec 2026 12:55:24 +0000
Message-ID: <608413.rc5074099810@nixpkgs.nixlore.dev>
In-Reply-To: <608413.rc5073832288@nixpkgs.nixlore.dev>
References: <608413@nixpkgs.nixlore.dev> <608413.rc5073832288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608413#discussion_r5074099810
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libretroPackages/cores/pcsx2.nix b/pkgs/by-name/li/libretroPackages/cores/pcsx2.nix
> @@ -1,62 +1,40 @@
> [...]
>  
> -  extraNativeBuildInputs = [
> -    cmake
> -    pkg-config
> -  ];
> +  postPatch = ''
> +    substituteInPlace cmake/BuildParameters.cmake \
> +      --replace-fail '"''${GIT_VERSION}"' '"${builtins.substring 0 7 finalAttrs.src.rev}"'

I tried, but upstream's CMake file always runs `git rev-parse` itself and overwrites `GIT_VERSION`, so passing `-DGIT_VERSION` is ignored and the version ends up as `v2.0.0-`. `makeFlags` comes too late, since the value is set at configure time.

The plain Makefile does accept `GIT_VERSION` in `makeFlags`, but it detects x86 with `uname -p`, which prints `unknown` in our builds, so the SSE4/AVX/AVX2 code is silently left out. Setting `IS_X86=1` on x86_64 fixes that, so both ways need a workaround. I kept CMake because that is what the libretro buildbot uses.

I can switch to the Makefile if you prefer that.
