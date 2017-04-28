From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] Qt: purify plugin paths, unify Linux and Darwin builders
Date: Fri, 28 Apr 2017 16:20:25 +0000
Message-ID: <25285.rc113967730@nixpkgs.nixlore.dev>
In-Reply-To: <25285.patch.9d9ab3de98b3@nixpkgs.nixlore.dev>
References: <25285@nixpkgs.nixlore.dev> <25285.patch.9d9ab3de98b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25285#discussion_r113967730
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.8/qtbase/mkspecs-libgl.patch b/pkgs/development/libraries/qt-5/5.8/qtbase/mkspecs-libgl.patch
> @@ -1,15 +0,0 @@
> [...]
> -@@ -12,8 +12,8 @@ QMAKE_INCDIR            =
> - QMAKE_LIBDIR            =
> - QMAKE_INCDIR_X11        =
> - QMAKE_LIBDIR_X11        =
> --QMAKE_INCDIR_OPENGL     =
> --QMAKE_LIBDIR_OPENGL     =
> -+QMAKE_INCDIR_OPENGL     = @mesa_inc@/include
> -+QMAKE_LIBDIR_OPENGL     = @mesa_lib@/lib

This should be included in qt5/5.8/qtbase/default.nix L94 for the mac mkspec, too. I suspect these are the missing dependencies for building qtwebkit on mac, because of the "missing OpenGL" errors i see.
