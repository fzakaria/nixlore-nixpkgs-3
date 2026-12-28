From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libretro.pcsx2: switch to libretro/parallel-ps2, enable on aarch64 and darwin
Date: Mon, 28 Dec 2026 12:24:16 +0000
Message-ID: <608413.rc5073832288@nixpkgs.nixlore.dev>
In-Reply-To: <608413.patch.bcb4a0cc09fe@nixpkgs.nixlore.dev>
References: <608413@nixpkgs.nixlore.dev> <608413.patch.bcb4a0cc09fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608413#discussion_r5073832288
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228122416.LSrQPqa1M98dX8r6qPwXbdwUDxvCtMUH71aliI-uZfo@z>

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

Can't we set this via `makeFlags` or something instead?
