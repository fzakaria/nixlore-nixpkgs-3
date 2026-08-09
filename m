From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] qt6: fix cross for most modules
Date: Sun, 09 Aug 2026 12:45:39 +0000
Message-ID: <550761.rc3743831367@nixpkgs.nixlore.dev>
In-Reply-To: <550761.patch.053e79b9726d@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev> <550761.patch.053e79b9726d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761#discussion_r3743831367
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260809124539.EY6eC2QnA7V_CBo4owjz_5EyIgUHiqamvy202ofOtYo@z>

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

Note there's a typo here with the extra `D` from the `-D` prefix.

Please put in a separate commit, at the top of `cmakeFlags`, the following:

```nix
    (lib.cmakeBool "FEATURE_clang" withClang)
```
