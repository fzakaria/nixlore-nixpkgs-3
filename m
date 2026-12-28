From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libretro.pcsx2: switch to libretro/parallel-ps2, enable on aarch64 and darwin
Date: Mon, 28 Dec 2026 14:35:20 +0000
Message-ID: <608413.rc5075085980@nixpkgs.nixlore.dev>
In-Reply-To: <608413.rc5073832288@nixpkgs.nixlore.dev>
References: <608413@nixpkgs.nixlore.dev> <608413.rc5073832288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608413#discussion_r5075085980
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

Done! Thanks
