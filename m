From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: 0.2.0 -> 0.3.0
Date: Sat, 29 Sep 2018 19:58:07 +0000
Message-ID: <47534.rc221438265@nixpkgs.nixlore.dev>
In-Reply-To: <47534.rc221438224@nixpkgs.nixlore.dev>
References: <47534@nixpkgs.nixlore.dev> <47534.rc221438224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47534#discussion_r221438265
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/default.nix b/pkgs/development/compilers/zig/default.nix
> @@ -1,30 +1,23 @@
> [...]
>      "-DCMAKE_BUILD_TYPE=Release"
> -    "-DZIG_EACH_LIB_RPATH=On"
>    ];
>  
> -  preConfigure = ''
> -    cmakeFlags="$cmakeFlags -DZIG_LIBC_STATIC_LIB_DIR=$(dirname $(cc -print-file-name=crtbegin.o)) -DZIG_DYNAMIC_LINKER=$(cc -print-file-name=ld-linux-x86-64.so.2)"
> -  '';
> -

Correct! This is a happy side-effect of Zig's static Linux binaries (which even work on NixOS). libc is detected at runtime.
