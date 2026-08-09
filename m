From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] qt6: fix cross for most modules
Date: Sun, 09 Aug 2026 21:54:56 +0000
Message-ID: <550761.rc3745415422@nixpkgs.nixlore.dev>
In-Reply-To: <550761.rc3743779949@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev> <550761.rc3743779949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761#discussion_r3745415422
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260809215456.nuJRrY4c_o1-kGuKsln1G0hmHwmdyFx1gt0ty1ZC4ns@z>

> diff --git a/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix b/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
> @@ -59,12 +59,13 @@ qtModule {
>    ];
>  
>    cmakeFlags = [
> -    "-DQt6ShaderToolsTools_DIR=${pkgsBuildBuild.qt6.qtshadertools}/lib/cmake/Qt6ShaderTools"
> +    "-DQt6ShaderToolsTools_DIR=${pkgsBuildBuild.qt6.qtshadertools}/lib/cmake/Qt6ShaderToolsTools"

> coin toss depending on person who ends up reviewing the PR

Indeed! This topic is under debate at:

- https://github.com/NixOS/nixpkgs/pull/400934

In addition to the general reasons for which I'm against commits with mixed content, I'll list additional commits relevant to this PR:

- None of us is an official maintainer who is strongly familiar with the Qt6 ecosystem, so we have to take as low risks as possible.
- The risk can be lowered if the commits we perform are as surgical as possible.
- In case we will make a mistake, it will be easier to pick the faulty commits we did, and revert only these.
