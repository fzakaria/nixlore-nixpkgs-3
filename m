From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] qt6: fix cross for most modules
Date: Sun, 27 Dec 2026 17:21:18 +0000
Message-ID: <550761.rc5067534292@nixpkgs.nixlore.dev>
In-Reply-To: <550761.rc5066080436@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev> <550761.rc5066080436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761#discussion_r5067534292
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227172118.6scfoWbtWAusvIgMl4CClv8R19hb_PmAWnrBNMHwF-0@z>

> diff --git a/pkgs/development/libraries/qt-6/modules/qttools/default.nix b/pkgs/development/libraries/qt-6/modules/qttools/default.nix
> @@ -38,12 +38,21 @@ qtModule {
>    ++ lib.optionals stdenv.hostPlatform.isDarwin [ cups ];
>  
>    cmakeFlags =
> +    let
> +      # The tools imported from the build platform have to come from a build
> +      # configured the same way: with clang enabled, Qt6ToolsTools is expected
> +      # to export qdoc, which a build without clang does not provide.
> +      qttoolsBuildBuild = pkgsBuildBuild.qt6.qttools.override {

Yes, it is supposed to be more accurate.
