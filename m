From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] qt6: fix cross for most modules
Date: Sun, 27 Dec 2026 11:45:29 +0000
Message-ID: <550761.rc5066080436@nixpkgs.nixlore.dev>
In-Reply-To: <550761.patch.5cf310a05d12@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev> <550761.patch.5cf310a05d12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761#discussion_r5066080436
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227114529.MZnK55pWanh03aPHH2ck6IGCc7hUvk5UqvUVGh1yPQA@z>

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

This is presumably good enough to drop the scope shenanigans at top level?
