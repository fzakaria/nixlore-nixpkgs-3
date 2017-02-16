From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wxPython30: fix on darwin
Date: Thu, 16 Feb 2017 21:21:26 +0000
Message-ID: <22814.rc101629428@nixpkgs.nixlore.dev>
In-Reply-To: <22814.patch.c2a573365422@nixpkgs.nixlore.dev>
References: <22814@nixpkgs.nixlore.dev> <22814.patch.c2a573365422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22814#discussion_r101629428
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wxPython/3.0.nix b/pkgs/development/python-modules/wxPython/3.0.nix
> @@ -27,15 +30,27 @@ buildPythonPackage rec {
> [...]
> +      --replace "distutils.unixccompiler.UnixCCompiler = MyUnixCCompiler" ""
> +    # this check is supposed to only return false on older systems running non-framework python
> +    substituteInPlace src/osx_cocoa/_core_wrap.cpp \
> +      --replace "return wxPyTestDisplayAvailable();" "return true;"
> +  '';
>  
> -  NIX_LDFLAGS = "-lX11 -lgdk-x11-2.0";
> +  NIX_LDFLAGS = if stdenv.isDarwin then "" else "-lX11 -lgdk-x11-2.0";

`lib.optionalString (!stdenv.isDarwin)` is a bit nicer for this
