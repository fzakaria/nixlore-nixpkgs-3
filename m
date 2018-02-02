From: "kliu128" <kliu128@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] looking-glass-client: init at a10
Date: Fri, 02 Feb 2018 00:33:58 +0000
Message-ID: <34386.rc165530360@nixpkgs.nixlore.dev>
In-Reply-To: <34386.rc165530005@nixpkgs.nixlore.dev>
References: <34386@nixpkgs.nixlore.dev> <34386.rc165530005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34386#discussion_r165530360
X-GitHub-Login: kliu128
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/looking-glass-client/default.nix b/pkgs/applications/virtualization/looking-glass-client/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    repo = "LookingGlass";
> +    rev = version;
> +    sha256 = "10jxnkrvskjzkg86iz3hnb5v91ykzx6pvcnpy1v4436g5f2d62wn";
> +  };
> +
> +  nativeBuildInputs = [ pkgconfig ];
> +
> +  buildInputs = [ SDL SDL2 SDL2_ttf openssl spice_protocol fontconfig

If I don't include it, the build fails with:

```
make: *** [Makefile:29: .build/spice/spice.o] Error 1
In file included from main.c:24:0:
/nix/store/v4g1iqhh5y35ccc73bs82flijyvva2ys-SDL2_ttf-2.0.14/include/SDL2/SDL_ttf.h:34:17: fatal error: SDL.h: No such file or directory
 #include "SDL.h"
                 ^
compilation terminated.
make: *** [Makefile:29: .build/main.o] Error 1
```

Which seems a little weird (is the SDL2 library trying to find SDL1 headers or something?), but adding the SDL buildInput fixes it.
