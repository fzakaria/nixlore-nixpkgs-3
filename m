From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Feature/qt clang integration
Date: Mon, 03 Jun 2019 11:58:21 +0000
Message-ID: <61348.rc289808808@nixpkgs.nixlore.dev>
In-Reply-To: <61348.patch.3d808802f52c@nixpkgs.nixlore.dev>
References: <61348@nixpkgs.nixlore.dev> <61348.patch.3d808802f52c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61348#discussion_r289808808
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/qtcreator/default.nix b/pkgs/development/tools/qtcreator/default.nix
> @@ -19,10 +19,12 @@ stdenv.mkDerivation rec {
> [...]
>    };
>  
> -  buildInputs = [ qtbase qtscript qtquickcontrols qtdeclarative ];
> +  buildInputs = [ qtbase qtscript qtquickcontrols qtdeclarative llvmPackages_8.libclang llvmPackages_8.clang-unwrapped llvmPackages_8.clang llvmPackages_8.llvm ];
>  
>    nativeBuildInputs = [ qmake makeWrapper ];
>  
> +  patches = [ ./0001-Fix-clang-libcpp-regexp.patch ];

You should explain why is the patch needed.
