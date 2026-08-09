From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] qt6: fix cross for most modules
Date: Sun, 09 Aug 2026 13:51:13 +0000
Message-ID: <550761.rc3744008596@nixpkgs.nixlore.dev>
In-Reply-To: <550761.rc3743808487@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev> <550761.rc3743808487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761#discussion_r3744008596
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260809135113.6-tGrLK4mV1_-De7tWTHpjfK4CHbhM3ZzSLYLaRhDdI@z>

> diff --git a/pkgs/development/libraries/qt-6/modules/qtquick3dphysics.nix b/pkgs/development/libraries/qt-6/modules/qtquick3dphysics.nix
> @@ -12,5 +11,12 @@ qtModule {
>      qtbase
>      qtquick3d
>    ];
> +
> +  cmakeFlags = [
> +    "-DQt6ShaderToolsTools_DIR=${pkgsBuildBuild.qt6.qtshadertools}/lib/cmake/Qt6ShaderToolsTools"
> +    "-DQt6QuickTools_DIR=${pkgsBuildBuild.qt6.qtdeclarative}/lib/cmake/Qt6QuickTools"

Seems like optional components that should be added in a separate commit:

https://github.com/qt/qtquick3dphysics/blob/07dd4881d9a272b891e446c2588a9f3819cccd0f/CMakeLists.txt#L24

Are you sure in this case that adding these `cmakeFlags` is what makes this qt package cross build? Maybe it will cross build with only the optional components in `propagatedBuildInputs`?
