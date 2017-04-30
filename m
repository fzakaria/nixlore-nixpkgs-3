From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] Qt: purify plugin paths, unify Linux and Darwin builders
Date: Sun, 30 Apr 2017 13:52:45 +0000
Message-ID: <25285.rc114075843@nixpkgs.nixlore.dev>
In-Reply-To: <25285.rc113967730@nixpkgs.nixlore.dev>
References: <25285@nixpkgs.nixlore.dev> <25285.rc113967730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25285#discussion_r114075843
X-GitHub-Login: vcunat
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

I'm not sure what libGL should be used on macs.
