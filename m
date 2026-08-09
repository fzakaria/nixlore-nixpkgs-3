From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] qt6: fix cross for most modules
Date: Sun, 09 Aug 2026 16:51:11 +0000
Message-ID: <550761.rc3744527301@nixpkgs.nixlore.dev>
In-Reply-To: <550761.rc3743779949@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev> <550761.rc3743779949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761#discussion_r3744527301
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260809165111.icxNpNhHV6M-roMRT79AAOImW431BCJIOk-Wo1uEeS8@z>

> diff --git a/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix b/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
> @@ -59,12 +59,13 @@ qtModule {
>    ];
>  
>    cmakeFlags = [
> -    "-DQt6ShaderToolsTools_DIR=${pkgsBuildBuild.qt6.qtshadertools}/lib/cmake/Qt6ShaderTools"
> +    "-DQt6ShaderToolsTools_DIR=${pkgsBuildBuild.qt6.qtshadertools}/lib/cmake/Qt6ShaderToolsTools"

It's not particularly convincing to me (I'd put a line in the commit message at most if it were up to me) but I'll split it anyway when I redo the branch so we can move forward :)

Personally I find this and some of the other commit splitting you desire in this PR to be excessive (e.g. removing unused function args in a commit that focuses on something else), and it has been a recurring frustration for me that it's basically a coin toss depending on person who ends up reviewing the PR how I should've presented the initial commits; in the past when I did have very fine-grained commits in PRs I've told to squash merge them all, wasting work doing exactly what you would like to see here.
