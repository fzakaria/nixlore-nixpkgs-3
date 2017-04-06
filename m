From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt58: extend darwin compatibility
Date: Thu, 06 Apr 2017 21:34:47 +0000
Message-ID: <24340.rc110273229@nixpkgs.nixlore.dev>
In-Reply-To: <24340.patch.775531c1e3d9@nixpkgs.nixlore.dev>
References: <24340@nixpkgs.nixlore.dev> <24340.patch.775531c1e3d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24340#discussion_r110273229
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.8/qtwebkit/0004-icucore-darwin.patch b/pkgs/development/libraries/qt-5/5.8/qtwebkit/0004-icucore-darwin.patch
> @@ -0,0 +1,11 @@
> +--- qtwebkit-opensource-src-5.8.0.orig/Source/WTF/WTF.pri
> ++++ qtwebkit-opensource-src-5.8.0/Source/WTF/WTF.pri
> +@@ -12,7 +12,7 @@
> +     # Mac OS does ship libicu but not the associated header files.
> +     # Therefore WebKit provides adequate header files.
> +     INCLUDEPATH = $${ROOT_WEBKIT_DIR}/Source/WTF/icu $$INCLUDEPATH
> +-    LIBS += -licucore
> ++    LIBS += /usr/lib/libicucore.dylib

This should probably be added to `__impureHostDeps`
