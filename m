From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Qt 5: Fix debug flags
Date: Fri, 19 Jan 2018 19:02:11 +0000
Message-ID: <34047.rc162704878@nixpkgs.nixlore.dev>
In-Reply-To: <34047.patch.4a39533ab3a6@nixpkgs.nixlore.dev>
References: <34047@nixpkgs.nixlore.dev> <34047.patch.4a39533ab3a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34047#discussion_r162704878
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/mkDerivation.nix b/pkgs/development/libraries/qt-5/mkDerivation.nix
> @@ -11,17 +11,19 @@ let
> [...]
>        (args.cmakeFlags or [])
> -      ++ [ "-DBUILD_TESTING=OFF" ]
> -      ++ optional (debug != null)
> -          (if debug then "-DCMAKE_BUILD_TYPE=Debug"
> -                    else "-DCMAKE_BUILD_TYPE=Release");
> +      ++ [
> +        "-DBUILD_TESTING=OFF"
> +        ''-DCMAKE_BUILD_TYPE=${if debug then "Debug" else "Release"}''

Why use apostrophes instead of double quotes?
