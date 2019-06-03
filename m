From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Feature/qt clang integration
Date: Mon, 03 Jun 2019 14:54:23 +0000
Message-ID: <61348.rc289886246@nixpkgs.nixlore.dev>
In-Reply-To: <61348.rc289808726@nixpkgs.nixlore.dev>
References: <61348@nixpkgs.nixlore.dev> <61348.rc289808726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61348#discussion_r289886246
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/qtcreator/default.nix b/pkgs/development/tools/qtcreator/default.nix
> @@ -34,6 +36,27 @@ stdenv.mkDerivation rec {
> [...]
> +      --replace 'INCLUDEPATH += $$LLVM_INCLUDEPATH' 'INCLUDEPATH += $$LLVM_INCLUDEPATH ${llvmPackages_8.clang-unwrapped}'
> +
> +    # Fix paths to libclang library.
> +    substituteInPlace src/shared/clang/clang_installation.pri \
> +      --replace 'LIBCLANG_LIBS = -L$${LLVM_LIBDIR}' 'LIBCLANG_LIBS = -L${llvmPackages_8.libclang}/lib' \
> +      --replace 'LIBCLANG_LIBS += $${CLANG_LIB}' 'LIBCLANG_LIBS += -lclang'
> +
> +    # Fix clazy plugin name.

Let's add this as a comment too. To be clear: I just fear that reason for all these little things will be lost in half a year.
