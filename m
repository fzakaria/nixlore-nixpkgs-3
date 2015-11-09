From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Backport Qt 5.5 improvements to release-15.09
Date: Mon, 09 Nov 2015 16:53:31 +0000
Message-ID: <10918.c155121419@nixpkgs.nixlore.dev>
In-Reply-To: <10918@nixpkgs.nixlore.dev>
References: <10918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10918#issuecomment-155121419
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't run nox-review yet (low disk-space and I have some other CPU hogging processes on my system today). But one of the goals of this PR was to be able to use Qt 5.5 in QtCreator, and that doesn't work. It fails the same way on master*:

```
$ ./result/bin/qtcreator
file:///nix/store/zmpf6ydrjdydd85wh6splpywv6aj4782-qtcreator-3.4.2/share/qtcreator/welcomescreen/welcomescreen.qml:31:1: module "QtQuick" is not installed 
     import QtQuick 2.1 
     ^
```

This breaks the welcome screen (all white / blank).

\* I use the following patch to build qtcreator with qt55:

``` patch
diff --git a/pkgs/development/qtcreator/default.nix b/pkgs/development/qtcreator/default.nix
index 8dabd33..f920226 100644
--- a/pkgs/development/qtcreator/default.nix
+++ b/pkgs/development/qtcreator/default.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
     sha256 = "1asbfphws0aqs92gjgh0iqzr1911kg51r9al44jxpfk88yazjzgm";
   };

-  buildInputs = [ makeWrapper qtLib.base qtLib.script qtLib.quickcontrols qtLib.declarative ];
+  buildInputs = [ makeWrapper qtLib.qtbase qtLib.qtscript qtLib.qtquickcontrols qtLib.qtdeclarative ];

   doCheck = false;

@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
     Categories=Qt;Development;IDE;
     __EOF__
     # Wrap the qtcreator binary
-    addToSearchPath QML2_IMPORT_PATH "${qtLib.quickcontrols}/lib/qt5/qml"
+    addToSearchPath QML2_IMPORT_PATH "${qtLib.qtquickcontrols}/lib/qt5/qml"
     wrapProgram $out/bin/qtcreator \
       --prefix QT_PLUGIN_PATH : "$QT_PLUGIN_PATH" \
       --prefix QML_IMPORT_PATH : "$QML_IMPORT_PATH" \
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a91d3da..e682ea2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8107,7 +8107,7 @@ let
   });

   qtcreator = callPackage ../development/qtcreator {
-    qtLib = qt54;
+    qtLib = qt55;
     withDocumentation = true;
   };

```
