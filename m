From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] qt6: fix cross for most modules
Date: Sun, 09 Aug 2026 13:38:00 +0000
Message-ID: <550761.rc3743972833@nixpkgs.nixlore.dev>
In-Reply-To: <550761.rc3743808487@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev> <550761.rc3743808487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761#discussion_r3743972833
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260809133800.0gwhx-AFPJiASmPduZWwROS48O8s-tPwonnnw6mC6q4@z>

> diff --git a/pkgs/development/libraries/qt-6/modules/qtquick3dphysics.nix b/pkgs/development/libraries/qt-6/modules/qtquick3dphysics.nix
> @@ -12,5 +11,12 @@ qtModule {
>      qtbase
>      qtquick3d
>    ];
> +
> +  cmakeFlags = [
> +    "-DQt6ShaderToolsTools_DIR=${pkgsBuildBuild.qt6.qtshadertools}/lib/cmake/Qt6ShaderToolsTools"
> +    "-DQt6QuickTools_DIR=${pkgsBuildBuild.qt6.qtdeclarative}/lib/cmake/Qt6QuickTools"

I'm sure so far as that the build warns about these missing tools - it may be the case that the qt6 CMake is a bit too eager in demanding tools for various packages, but I just went the direction of supplying anything it complains about.

There are no consumers in nixpkgs, so I don't see a quick way to test whether we have an issue at runtime or not. I could defensively add them to `propagatedBuildInputs` as well under the assumption that since all other modules want them at runtime, if they want the tools, this one willl want them too.
