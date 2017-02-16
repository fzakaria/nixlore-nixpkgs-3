From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wxPython30: fix on darwin
Date: Thu, 16 Feb 2017 23:50:44 +0000
Message-ID: <22814.rc101656733@nixpkgs.nixlore.dev>
In-Reply-To: <22814.rc101629690@nixpkgs.nixlore.dev>
References: <22814@nixpkgs.nixlore.dev> <22814.rc101629690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22814#discussion_r101656733
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wxPython/3.0.nix b/pkgs/development/python-modules/wxPython/3.0.nix
> @@ -27,15 +30,27 @@ buildPythonPackage rec {
> [...]
> -  NIX_LDFLAGS = "-lX11 -lgdk-x11-2.0";
> +  NIX_LDFLAGS = if stdenv.isDarwin then "" else "-lX11 -lgdk-x11-2.0";
>  
>    buildPhase = "";
>  
>    installPhase = ''
> -    ${python.interpreter} setup.py install WXPORT=gtk2 NO_HEADERS=1 BUILD_GLCANVAS=${if openglSupport then "1" else "0"} UNICODE=1 --prefix=$out
> +    ${python.interpreter} setup.py install WXPORT=${if stdenv.isDarwin then "osx_cocoa" else "gtk2"} NO_HEADERS=1 BUILD_GLCANVAS=${if openglSupport then "1" else "0"} UNICODE=1 --prefix=$out

No
