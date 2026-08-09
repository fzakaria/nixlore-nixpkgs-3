From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] qt6: fix cross for most modules
Date: Sun, 09 Aug 2026 12:39:25 +0000
Message-ID: <550761.rc3743814812@nixpkgs.nixlore.dev>
In-Reply-To: <550761.patch.5cf310a05d12@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev> <550761.patch.5cf310a05d12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761#discussion_r3743814812
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260809123925.96wfsBcvxIy1AuO1iGRx0kr-N5HFMihal7Yk2rAxNZk@z>

> diff --git a/pkgs/development/libraries/qt-6/modules/qtscxml.nix b/pkgs/development/libraries/qt-6/modules/qtscxml.nix
> @@ -10,4 +13,13 @@ qtModule {
> [...]
> +  cmakeFlags =
> +    lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
> +      "-DQt6ScxmlTools_DIR=${pkgsBuildBuild.qt6.qtscxml}/lib/cmake/Qt6ScxmlTools"
> +    ]
> +    ++ [
> +      "-DQt6QuickTools_DIR=${pkgsBuildBuild.qt6.qtdeclarative}/lib/cmake/Qt6QuickTools"
> +      "-DQt6QmlTools_DIR=${pkgsBuildBuild.qt6.qtdeclarative}/lib/cmake/Qt6QmlTools"
> +    ];

Same here regarding formatting.
