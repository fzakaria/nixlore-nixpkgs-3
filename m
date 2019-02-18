From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt511.qtwebkit: fix on darwin
Date: Mon, 18 Feb 2019 03:55:49 +0000
Message-ID: <55983.rc257551729@nixpkgs.nixlore.dev>
In-Reply-To: <55983.patch.f212dd2e32f5@nixpkgs.nixlore.dev>
References: <55983@nixpkgs.nixlore.dev> <55983.patch.f212dd2e32f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55983#discussion_r257551729
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.9/qtwebkit.patch b/pkgs/development/libraries/qt-5/5.9/qtwebkit.patch
> @@ -1,16 +1,3 @@
> [...]
> ---- a/Source/WTF/WTF.pri
> -+++ b/Source/WTF/WTF.pri
> -@@ -12,7 +12,7 @@ mac {
> -     # Mac OS does ship libicu but not the associated header files.
> -     # Therefore WebKit provides adequate header files.
> -     INCLUDEPATH = $${ROOT_WEBKIT_DIR}/Source/WTF/icu $$INCLUDEPATH
> --    LIBS += -licucore
> -+    LIBS += /usr/lib/libicucore.dylib

@periklis Was there a specific reason you didn't use `darwin.ICU` instead?
