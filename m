From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_gegl=5F0=5F3:_0.3.26_=E2=86=92_0.3.28?=
Date: Tue, 30 Jan 2018 20:16:30 +0000
Message-ID: <34428.rc164866108@nixpkgs.nixlore.dev>
In-Reply-To: <34428.patch.e621f1727433@nixpkgs.nixlore.dev>
References: <34428@nixpkgs.nixlore.dev> <34428.patch.e621f1727433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34428#discussion_r164866108
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gegl/3.0.nix b/pkgs/development/libraries/gegl/3.0.nix
> @@ -3,21 +3,27 @@
> [...]
>    enableParallelBuilding = true;
>  
> -  doCheck = true;
> +  # GEGL_SWAP=RAM GEGL_PATH=../../operations ./buffer-test
> +  # dyld: Library not loaded: @rpath/libjson-glib-1.0.0.dylib
> +  #   Referenced from: /private/tmp/nix-build-gegl-0.3.28.drv-0/gegl-0.3.28/tests/buffer/.libs/buffer-test
> +  #   Reason: image not found
> +  doCheck = !stdenv.isDarwin;

I think dependencies that link against this library will run into the same issue.
