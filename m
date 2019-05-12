From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] release-cross.nix changes/fixes
Date: Sun, 12 May 2019 19:20:20 +0000
Message-ID: <61168.rc283150250@nixpkgs.nixlore.dev>
In-Reply-To: <61168.rc282357124@nixpkgs.nixlore.dev>
References: <61168@nixpkgs.nixlore.dev> <61168.rc282357124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61168#discussion_r283150250
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -2,14 +2,15 @@
> [...]
>  , libglvnd
>  , enableRadv ? true
>  , galliumDrivers ? null
>  , driDrivers ? null
>  , vulkanDrivers ? null
>  , eglPlatforms ? [ "x11" ] ++ lib.optionals stdenv.isLinux [ "wayland" "drm" ]
>  , OpenGL, Xplugin
> +, withValgrind ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAarch32, valgrind-light

I prefer to use ```with*``` flags as they are more obvious. I guess we can always do something like ```withValgrind ? valgrind != null```, but it's a little awkward to go the other way with ```valgrind ? (if withValgrind then null else ?)```
