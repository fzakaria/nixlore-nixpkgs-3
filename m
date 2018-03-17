From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Build QGIS and dependencies on darwin
Date: Sat, 17 Mar 2018 12:20:10 +0000
Message-ID: <36902.rc175256509@nixpkgs.nixlore.dev>
In-Reply-To: <36902.patch.3391006fd584@nixpkgs.nixlore.dev>
References: <36902@nixpkgs.nixlore.dev> <36902.patch.3391006fd584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36902#discussion_r175256509
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qscintilla/default.nix b/pkgs/development/libraries/qscintilla/default.nix
> @@ -14,9 +14,15 @@ stdenv.mkDerivation rec {
> [...]
>    };
>  
> -  buildInputs = if withQt5 then [ qtbase ] else [ qt4 ];
> +  buildInputs = if withQt5 then ([ qtbase ] ++ (stdenv.lib.optional stdenv.isDarwin qtmacextras)) else [ qt4 ];
>    nativeBuildInputs = [ unzip ] ++ (if withQt5 then [ qmake ] else [ qmake4Hook ]);
>  
> +  # Fix Xcode 8 compilation problem
> +  xcodePatch = fetchurl { url = "https://raw.githubusercontent.com/Homebrew/formula-patches/a651d71/qscintilla2/xcode-8.patch";

either add this directly in the `patches` list, or put it in a `let in` expression.
