From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.itk: fix build with swig >= 4.5.0
Date: Wed, 02 Dec 2026 21:20:32 +0000
Message-ID: <593451.rc4776222891@nixpkgs.nixlore.dev>
In-Reply-To: <593451.patch.772780d5a333@nixpkgs.nixlore.dev>
References: <593451@nixpkgs.nixlore.dev> <593451.patch.772780d5a333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593451#discussion_r4776222891
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202212032.nlYtC4hPBzPgCQyXBAlCKFSZqyfVXduetBYqHI1iZsg@z>

> diff --git a/pkgs/development/libraries/itk/generic.nix b/pkgs/development/libraries/itk/generic.nix
> @@ -106,6 +106,23 @@ stdenv.mkDerivation {
>          '#include "itkSingletonMacro.h"' \
>          '#include "itkSingletonMacro.h"
>          #include <cstdint>'
> +  ''
> +  # swig v4.5.0 removed these Python 2 API macros, but upstream hasn't updated their code yet
> +  # see https://github.com/InsightSoftwareConsortium/ITK/issues/7238
> +  + lib.optionalString enablePython ''
> +    substituteInPlace Wrapping/Generators/Python/PyBase/pyBase.i \

Note that substituteInPlace takes multiple positional arguments, so it's not necessary to call it individually for each file like this.
