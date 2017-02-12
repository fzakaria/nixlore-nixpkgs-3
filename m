From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openshot-qt: 2.1.0 -> 2.2.0
Date: Sun, 12 Feb 2017 20:21:55 +0000
Message-ID: <22710.c279245458@nixpkgs.nixlore.dev>
In-Reply-To: <22710@nixpkgs.nixlore.dev>
References: <22710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22710#issuecomment-279245458
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the changes.

> * https://github.com/NixOS/nixpkgs/pull/22710.diff 

There are a lot of changes in the diff without changes in the actual nix
expression.  Would it be possible to keep the unchanged things actually
unchanged?

For example, is this change necessary?

-  libopenshot = callPackage ./libopenshot.nix {};
+  libopenshot = callPackage ./libopenshot.nix { };

Or this?

-    license = licenses.gpl3Plus;
+    license = with licenses; gpl3Plus;

-    platforms = platforms.linux;
+    platforms = with platforms; linux;

It is always good to keep the diff minimal for everybody to see the real
changes and not all that formatting noise.  It saves everybody time.

For example:

-  propagatedBuildInputs = [
-    qt55.qtbase
-    qt55.qtmultimedia
-    libopenshot
-  ];
+  propagatedBuildInputs =
+  [ libopenshot qt5.qtbase qt5.qtmultimedia ];

If you change qt55 to qt5, I should see no change to libopenshot.
However, in your diff, there is a change which I have to pay attention
to and there will be in the future, e.g. if somebody changes qt5 to qt.

Or this:

-  buildInputs = [
-    cmake doxygen
-    imagemagick ffmpeg qt55.qtbase qt55.qtmultimedia swig python3 ruby
-    unittest-cpp cppzmq czmqpp
+  buildInputs =
+  [ pkgconfig cmake doxygen imagemagick ffmpeg qt55.qtbase qt55.qtmultimedia
+    swig python3 ruby unittest-cpp cppzmq czmqpp

Did something change in regard with cmake, doxygen, unittest-cpp cppzmq
czmqpp?  If no, why does it need to be in the diff?

This doesn't bring anything either, or does it?

-  openshot-qt = callPackage ../applications/video/openshot-qt { };
+  openshot-qt = callPackage ../applications/video/openshot-qt { qt5 = qt55; };
