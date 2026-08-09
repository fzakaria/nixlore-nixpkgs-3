From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] qt6: fix cross for most modules
Date: Sun, 09 Aug 2026 13:41:59 +0000
Message-ID: <550761.rc3743983538@nixpkgs.nixlore.dev>
In-Reply-To: <550761.rc3743779949@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev> <550761.rc3743779949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761#discussion_r3743983538
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260809134159.7EXVbqH6KGRiG0hARUjlYWxfG0H3Hrg-reYxLgUMPoM@z>

> diff --git a/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix b/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
> @@ -59,12 +59,13 @@ qtModule {
>    ];
>  
>    cmakeFlags = [
> -    "-DQt6ShaderToolsTools_DIR=${pkgsBuildBuild.qt6.qtshadertools}/lib/cmake/Qt6ShaderTools"
> +    "-DQt6ShaderToolsTools_DIR=${pkgsBuildBuild.qt6.qtshadertools}/lib/cmake/Qt6ShaderToolsTools"

> Disagree, this flag would've had no net effect on native builds since it just adds a non-existent path to search, and fixing the typo is part of fixing the cross-compilation.

I understand it is _part_ of fixing cross, but it is clear that the author of that line meant to write what you wrote, so it'd be a bit nicer to give them credit in a separate commit because their intention was cross-compilation thoughtful. I understand why this argument is not as convincing as my other arguments regarding splitting commits, and it is not a blocker, but I hope this argument is convincing never the less.
