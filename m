From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Qt: Do not require mkDerivation
Date: Sat, 02 Jan 2021 02:59:45 +0000
Message-ID: <71089.rc550835480@nixpkgs.nixlore.dev>
In-Reply-To: <71089.patch.da2c7899f123@nixpkgs.nixlore.dev>
References: <71089@nixpkgs.nixlore.dev> <71089.patch.da2c7899f123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71089#discussion_r550835480
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/mkDerivation.nix b/pkgs/development/libraries/qt-5/mkDerivation.nix
> @@ -9,19 +9,6 @@ args:
> [...]
> -
> -    cmakeFlags =
> -      (args.cmakeFlags or [])
> -      ++ [
> -        ("-DCMAKE_BUILD_TYPE=" + (if debug then "Debug" else "Release"))
> -      ];
> -
>      enableParallelBuilding = args.enableParallelBuilding or true;

This should be redundant as both cmake and qmake setup hooks already enable this by default.
