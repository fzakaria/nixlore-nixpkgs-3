From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] qt6: fix cross for most modules
Date: Tue, 24 Nov 2026 07:58:05 +0000
Message-ID: <550761.rc4677047104@nixpkgs.nixlore.dev>
In-Reply-To: <550761.rc3743825848@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev> <550761.rc3743825848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761#discussion_r4677047104
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261124075805.Y1lYysMcj14NeqQJTGGH8Xml8FdY-8nxTt58x5NYtWU@z>

> diff --git a/pkgs/development/libraries/qt-6/modules/qttools/default.nix b/pkgs/development/libraries/qt-6/modules/qttools/default.nix
> @@ -37,13 +37,26 @@ qtModule {
> [...]
> +  # If we want to build withClang in cross, we need tools that are only built when clang is enabled for the native build
>    cmakeFlags =
> +    let
> +      qttoolsBuildBuild =
> +        if withClang then
> +          pkgsBuildBuild.qt6.qttools.override { withClang = true; }
> +        else
> +          pkgsBuildBuild.qt6.qttools;

This too.
