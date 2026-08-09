From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] qt6: fix cross for most modules
Date: Sun, 09 Aug 2026 13:39:27 +0000
Message-ID: <550761.rc3743976676@nixpkgs.nixlore.dev>
In-Reply-To: <550761.rc3743831367@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev> <550761.rc3743831367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761#discussion_r3743976676
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260809133927.8K-kTPz40tPCRwK4Ni6wzhknrzdH2eSNL4DTi7_yJmk@z>

> diff --git a/pkgs/development/libraries/qt-6/modules/qttools/default.nix b/pkgs/development/libraries/qt-6/modules/qttools/default.nix
> @@ -37,13 +37,26 @@ qtModule {
> [...]
> +    ]
> +    ++ lib.optionals (qtdeclarative != null) [
> +      "-DQt6QuickTools_DIR=${pkgsBuildBuild.qt6.qtdeclarative}/lib/cmake/Qt6QuickTools"
> +      "-DQt6QmlTools_DIR=${pkgsBuildBuild.qt6.qtdeclarative}/lib/cmake/Qt6QmlTools"
>      ]
>      ++ lib.optionals withClang [
> -      "-DFEATURE_clang=ON"
> +      (lib.cmakeBool "DFEATURE_clang" true)

Ah yes, that's much cleaner as well.
