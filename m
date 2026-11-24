From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] qt6: fix cross for most modules
Date: Tue, 24 Nov 2026 07:57:31 +0000
Message-ID: <550761.rc4677042544@nixpkgs.nixlore.dev>
In-Reply-To: <550761.rc3743829103@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev> <550761.rc3743829103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761#discussion_r4677042544
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261124075731.u1IP_TO4TM4ru37mhhGdMef7vgjSFTJUO6kHmnhuBI8@z>

> diff --git a/pkgs/development/libraries/qt-6/modules/qttools/default.nix b/pkgs/development/libraries/qt-6/modules/qttools/default.nix
> @@ -37,13 +37,26 @@ qtModule {
> [...]
> +    in
>      lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
> -      "-DQt6LinguistTools_DIR=${pkgsBuildBuild.qt6.qttools}/lib/cmake/Qt6LinguistTools"
> -      "-DQt6ToolsTools_DIR=${pkgsBuildBuild.qt6.qttools}/lib/cmake/Qt6ToolsTools"
> +      "-DQt6LinguistTools_DIR=${qttoolsBuildBuild}/lib/cmake/Qt6LinguistTools"
> +      "-DQt6ToolsTools_DIR=${qttoolsBuildBuild}/lib/cmake/Qt6ToolsTools"
> +    ]
> +    ++ lib.optionals (qtdeclarative != null) [

This review comment of mine still holds.
