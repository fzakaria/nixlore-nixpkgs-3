From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quake3e: init at 2019-09-09
Date: Tue, 24 Sep 2019 04:53:01 +0000
Message-ID: <69216.rc327426243@nixpkgs.nixlore.dev>
In-Reply-To: <69216.patch.e352c871961e@nixpkgs.nixlore.dev>
References: <69216@nixpkgs.nixlore.dev> <69216.patch.e352c871961e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69216#discussion_r327426243
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/quake3/quake3e/default.nix b/pkgs/games/quake3/quake3e/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  postPatch = ''
> +    sed -i -e 's#OpenGLLib = dlopen( dllname#OpenGLLib = dlopen( "${libGL}/lib/libGL.so"#' code/unix/linux_qgl.c
> +    sed -i -e 's#Sys_LoadLibrary( "libasound.so.2" )#Sys_LoadLibrary( "${alsaLib}/lib/libasound.so.2" )#' code/unix/linux_snd.c
> +    sed -i -e 's#Sys_LoadLibrary( "libXrandr.so.2" )#Sys_LoadLibrary( "${libXrandr}/lib/libXrandr.so.2" )#' code/unix/x11_randr.c
> +    sed -i -e 's#Sys_LoadLibrary( "libXxf86vm.so.1" )#Sys_LoadLibrary( "${libXxf86vm}/lib/libXxf86vm.so.1" )#' code/unix/x11_randr.c
> +    sed -i -e 's#Sys_LoadLibrary( "libXxf86dga.so.1" )#Sys_LoadLibrary( "${libXxf86dga}/lib/libXxf86dga.so.1" )#' code/unix/x11_dga.c
> +  '';

Instead of patching the source code to get the right path to the library, two possible less intrusive proposals:
1. you could change the build system and pass these libraries to the linker of the executable via LDFLAGS
2. you could fix the missing RPATH in the executable after linking the execuable in the fixupPhase with patchelf
