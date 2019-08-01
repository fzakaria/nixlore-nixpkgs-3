From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devilutionx: init at unstable-2019-07-28
Date: Thu, 01 Aug 2019 12:00:34 +0000
Message-ID: <65567.rc309660486@nixpkgs.nixlore.dev>
In-Reply-To: <65567.rc308519469@nixpkgs.nixlore.dev>
References: <65567@nixpkgs.nixlore.dev> <65567.rc308519469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65567#discussion_r309660486
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/devilutionx/default.nix b/pkgs/games/devilutionx/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  src = fetchgit {
> +    url = "https://github.com/diasurgical/devilutionX.git";
> +    inherit rev;
> +    sha256 = "0s812km118qq5pzlzvzfndvag0mp6yzvm69ykc97frdiq608zw4f";
> +  };
> +
> +  NIX_CFLAGS_COMPILE = "-I${SDL2_ttf}/include/SDL2";

```
~/nixpkgs> nix-build -A SDL2_ttf
/nix/store/s3x7vqpw2nbxgnqyq31q6562bsygv6wi-SDL2_ttf-2.0.15

~/nixpkgs> ls /nix/store/s3x7vqpw2nbxgnqyq31q6562bsygv6wi-SDL2_ttf-2.0.15/lib/pkgconfig/
SDL2_ttf.pc

~/nixpkgs> cat /nix/store/s3x7vqpw2nbxgnqyq31q6562bsygv6wi-SDL2_ttf-2.0.15/lib/pkgconfig/SDL2_ttf.pc
prefix=/nix/store/s3x7vqpw2nbxgnqyq31q6562bsygv6wi-SDL2_ttf-2.0.15
exec_prefix=${prefix}
libdir=${exec_prefix}/lib
includedir=${prefix}/include

Name: SDL2_ttf
Description: ttf library for Simple DirectMedia Layer with FreeType 2 support
Version: 2.0.15
Requires: sdl2 >= 2.0.8
Libs: -L${libdir} -lSDL2_ttf
Cflags: -I${includedir}/SDL2
```

Definitely something funky going on here... digging a bit deeper, stand by.
