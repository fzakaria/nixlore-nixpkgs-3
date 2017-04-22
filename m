From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python2Packages.pyspread: init at 1.1 (and fix wxPython to inject required dependencies)
Date: Sat, 22 Apr 2017 15:06:15 +0000
Message-ID: <25102.rc112811575@nixpkgs.nixlore.dev>
In-Reply-To: <25102.rc112804602@nixpkgs.nixlore.dev>
References: <25102@nixpkgs.nixlore.dev> <25102.rc112804602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25102#discussion_r112811575
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wxPython/3.0.nix b/pkgs/development/python-modules/wxPython/3.0.nix
> @@ -43,6 +45,15 @@ buildPythonPackage rec {
>      # this check is supposed to only return false on older systems running non-framework python
>      substituteInPlace src/osx_cocoa/_core_wrap.cpp \
>        --replace "return wxPyTestDisplayAvailable();" "return true;"
> +  '' + lib.optionalString (!stdenv.isDarwin) ''
> +    substituteInPlace wx/lib/wxcairo.py \
> +      --replace 'cairoLib = None' 'cairoLib = ctypes.CDLL("${cairo}/lib/libcairo.so")'

Sounds reasonable but out of scope for this PR no ? :)
