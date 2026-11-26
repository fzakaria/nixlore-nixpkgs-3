From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.itk: fix build with swig >= 4.5.0
Date: Thu, 26 Nov 2026 15:50:39 +0000
Message-ID: <593451.rc4710687757@nixpkgs.nixlore.dev>
In-Reply-To: <593451.patch.772780d5a333@nixpkgs.nixlore.dev>
References: <593451@nixpkgs.nixlore.dev> <593451.patch.772780d5a333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593451#discussion_r4710687757
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126155039.msvZJohtL6QldVzJoG3Sgmc2Brj2Eas2h5XL9L7sj6Q@z>

> diff --git a/pkgs/development/libraries/itk/generic.nix b/pkgs/development/libraries/itk/generic.nix
> @@ -106,6 +106,13 @@ stdenv.mkDerivation {
>          '#include "itkSingletonMacro.h"' \
>          '#include "itkSingletonMacro.h"
>          #include <cstdint>'
> +  ''
> +  + lib.optionalString enablePython ''
> +    # change python 2 API macro since swig removes them in v4.5.0.

nit: it's often better to have the comment outside the string, since then it can be changed without triggering a rebuild
