From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] qt6: fix cross for most modules
Date: Sun, 09 Aug 2026 12:28:09 +0000
Message-ID: <550761.rc3743779949@nixpkgs.nixlore.dev>
In-Reply-To: <550761.patch.4c726c98a2a4@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev> <550761.patch.4c726c98a2a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761#discussion_r3743779949
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260809122809.1dYx0P_MF4f_V8sRWMjbU8VNOmHQdiCk8gpFPB1j8E8@z>

> diff --git a/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix b/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
> @@ -59,12 +59,13 @@ qtModule {
>    ];
>  
>    cmakeFlags = [
> -    "-DQt6ShaderToolsTools_DIR=${pkgsBuildBuild.qt6.qtshadertools}/lib/cmake/Qt6ShaderTools"
> +    "-DQt6ShaderToolsTools_DIR=${pkgsBuildBuild.qt6.qtshadertools}/lib/cmake/Qt6ShaderToolsTools"

Technically, this diff hunk is not only fixing cross, but it is a more substantial typo fix, that would be more correct to put in a separate commit.
