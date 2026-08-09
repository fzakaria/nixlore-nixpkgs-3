From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] qt6: fix cross for most modules
Date: Sun, 09 Aug 2026 13:46:51 +0000
Message-ID: <550761.rc3743996715@nixpkgs.nixlore.dev>
In-Reply-To: <550761.rc3743810542@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev> <550761.rc3743810542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761#discussion_r3743996715
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260809134651.HPdMgX4ID3g_rTgG3uco7ZJVqa5GVL9pPvd6zKRbE3U@z>

> diff --git a/pkgs/development/libraries/qt-6/modules/qtquickeffectmaker.nix b/pkgs/development/libraries/qt-6/modules/qtquickeffectmaker.nix
> @@ -10,5 +11,13 @@ qtModule {
> [...]
>    ];
> +
> +  # Still doesn't cross-compile, because it's blocked explicitly:
> +  # "Skipping the build as the condition "NOT CMAKE_CROSSCOMPILING" is not met."
> +  cmakeFlags = [
> +    "-DQt6ShaderToolsTools_DIR=${pkgsBuildBuild.qt6.qtshadertools}/lib/cmake/Qt6ShaderToolsTools"
> +    "-DQt6QuickTools_DIR=${pkgsBuildBuild.qt6.qtdeclarative}/lib/cmake/Qt6QuickTools"
> +  ];

This should work, but TBH I'm not sure if maybe we should use `meta.broken = !lib.systems.equal stdenv.buildPlatform stdenv.hostPlatform`. I'd take the `lib.systems.equal` version as it is a bit less permissive.
