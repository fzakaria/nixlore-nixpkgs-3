From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] qt6: fix cross for most modules
Date: Sun, 27 Dec 2026 17:20:52 +0000
Message-ID: <550761.rc5067532315@nixpkgs.nixlore.dev>
In-Reply-To: <550761.rc5066083408@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev> <550761.rc5066083408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761#discussion_r5067532315
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227172052.Z6S7z2I4tngYLlDnTs2FlJeNnQTbmC1nYWZ79zTJOc8@z>

> diff --git a/pkgs/development/libraries/qt-6/qtModule.nix b/pkgs/development/libraries/qt-6/qtModule.nix
> @@ -17,6 +19,52 @@ let
> [...]
>    src = args.src or srcs.${pname}.src;
> +  isCrossBuild = !stdenv.buildPlatform.canExecute stdenv.hostPlatform;
> +  # The CMake packages of build tools that modules install, and that builds
> +  # against them have to be pointed at, see ./hooks/qt-cmake-tools-hook.sh.
> +  # These are only the packages of runnable tools: a module's library packages,
> +  # such as Qt6ShaderTools or Qt6UiTools, must keep coming from the module built
> +  # for the host platform.
> +  cmakeToolsPackages = {

> Can we somehow get this into the package definitions themselves or something? I really want to kill `qtModule` one day.

We _can_ make `qtModule` read a `passsthru.cmakeToolsPackages` list attribute if that's what you'd like to see.
