From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt58: enable darwin compatibility
Date: Tue, 21 Mar 2017 08:14:26 +0000
Message-ID: <24139.rc107094052@nixpkgs.nixlore.dev>
In-Reply-To: <24139.rc107064983@nixpkgs.nixlore.dev>
References: <24139@nixpkgs.nixlore.dev> <24139.rc107064983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24139#discussion_r107094052
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.8/qtbase/default.nix b/pkgs/development/libraries/qt-5/5.8/qtbase/default.nix
> @@ -15,7 +17,8 @@
>    cups ? null, mysql ? null, postgresql ? null,
>  
>    # options
> -  mesaSupported, mesa,
> +  mesaSupported ? (!stdenv.isDarwin),

afaik, mesa is supported for darwin, but the corresponding `mkspecs-libgl.path` has to be ported for darwin, too. I assume that the following defs in `mkspecs/common/mac.conf' have to be substituted by the mesa-buildInput:
```
QMAKE_LIBDIR            =

# sdk.prf will prefix the proper SDK sysroot
QMAKE_INCDIR_OPENGL     = \
    /System/Library/Frameworks/OpenGL.framework/Headers \
    /System/Library/Frameworks/AGL.framework/Headers/
```
Since this is an issue with all qt-5 releases, i would like to suggest a separate PR. What is your opinion?
