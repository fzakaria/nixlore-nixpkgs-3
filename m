From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] release-cross.nix changes/fixes
Date: Thu, 09 May 2019 06:48:39 +0000
Message-ID: <61168.rc282357124@nixpkgs.nixlore.dev>
In-Reply-To: <61168.patch.476c580605c0@nixpkgs.nixlore.dev>
References: <61168@nixpkgs.nixlore.dev> <61168.patch.476c580605c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61168#discussion_r282357124
X-GitHub-Login: JohnAZoidberg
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

In which cases do we default the package to null when it's possible to disable via an option?
You didn't but the `enableRadv` option does.
