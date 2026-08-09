From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] qt6: fix cross for most modules
Date: Sun, 09 Aug 2026 12:30:47 +0000
Message-ID: <550761.rc3743790392@nixpkgs.nixlore.dev>
In-Reply-To: <550761.patch.de860c49450d@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev> <550761.patch.de860c49450d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761#discussion_r3743790392
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260809123047.bFw4o7fwsgvy3pI9-2R4Yrp3j277Y7gRTbFFKoEUqhI@z>

> diff --git a/pkgs/development/libraries/qt-6/modules/qtgrpc.nix b/pkgs/development/libraries/qt-6/modules/qtgrpc.nix
> @@ -17,4 +20,20 @@ qtModule {
> [...]
> +    lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
> +      "-DQt6GrpcTools_DIR=${pkgsBuildBuild.qt6.qtgrpc}/lib/cmake/Qt6GrpcTools"
> +      "-DQt6ProtobufTools_DIR=${pkgsBuildBuild.qt6.qtgrpc}/lib/cmake/Qt6ProtobufTools"
> +    ]
> +    ++ [
> +      "-DQt6QuickTools_DIR=${pkgsBuildBuild.qt6.qtdeclarative}/lib/cmake/Qt6QuickTools"
> +      "-DQt6QmlTools_DIR=${pkgsBuildBuild.qt6.qtdeclarative}/lib/cmake/Qt6QmlTools"
> +    ];

Formatting will be nicer if you'd put the unconditional arguments before the conditional ones.
