From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] qt6: fix cross for most modules
Date: Sun, 09 Aug 2026 12:43:24 +0000
Message-ID: <550761.rc3743825848@nixpkgs.nixlore.dev>
In-Reply-To: <550761.patch.053e79b9726d@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev> <550761.patch.053e79b9726d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761#discussion_r3743825848
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260809124324.sqANWZQytr-qNAbhDr47r4tGSQ1oEzMtqyRCk18L0PA@z>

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

Equivalent, nix idiomatic, and ecplicit way of doing the same thing.

```suggestion
       qttoolsBuildBuild = pkgsBuildBuild.qt6.qttools.override {
         inherit withClang;
       };
```
