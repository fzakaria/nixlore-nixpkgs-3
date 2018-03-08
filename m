From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qt-5.qtlocation: fix QTBUG-65654
Date: Thu, 08 Mar 2018 20:01:07 +0000
Message-ID: <36558.patch.28f8580ec48a@nixpkgs.nixlore.dev>
In-Reply-To: <36558@nixpkgs.nixlore.dev>
References: <36558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36558/commits/28f8580ec48a6865fe7bd07da59317def4f58bd0
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-5/5.10/default.nix    |  1 +
 .../libraries/qt-5/5.10/qtlocation.patch            | 13 +++++++++++++
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/development/libraries/qt-5/5.10/qtlocation.patch

diff --git a/pkgs/development/libraries/qt-5/5.10/default.nix b/pkgs/development/libraries/qt-5/5.10/default.nix
index 2ff9a46bc772..72b5983acb26 100644
--- a/pkgs/development/libraries/qt-5/5.10/default.nix
+++ b/pkgs/development/libraries/qt-5/5.10/default.nix
@@ -39,6 +39,7 @@ let
   patches = {
     qtbase = [ ./qtbase.patch ] ++ optional stdenv.isDarwin ./qtbase-darwin.patch;
     qtdeclarative = [ ./qtdeclarative.patch ];
+    qtlocation = optional stdenv.cc.isClang [ ./qtlocation.patch ];
     qtscript = [ ./qtscript.patch ];
     qtserialport = [ ./qtserialport.patch ];
     qttools = [ ./qttools.patch ];
diff --git a/pkgs/development/libraries/qt-5/5.10/qtlocation.patch b/pkgs/development/libraries/qt-5/5.10/qtlocation.patch
new file mode 100644
index 000000000000..38c97d7a19d8
--- /dev/null
+++ b/pkgs/development/libraries/qt-5/5.10/qtlocation.patch
@@ -0,0 +1,13 @@
+diff --git a/src/3rdparty/mapbox-gl-native/deps/boost/1.62.0/include/boost/config.hpp b/src/3rdparty/mapbox-gl-native/deps/boost/1.62.0/include/boost/config.hpp
+index d49bb27..b61b29a 100644
+--- a/src/3rdparty/mapbox-gl-native/deps/boost/1.62.0/include/boost/config.hpp
++++ b/src/3rdparty/mapbox-gl-native/deps/boost/1.62.0/include/boost/config.hpp
+@@ -17,6 +17,8 @@
+ #ifndef BOOST_CONFIG_HPP
+ #define BOOST_CONFIG_HPP
+ 
++#define BOOST_NO_AUTO_PTR
++
+ // if we don't have a user config, then use the default location:
+ #if !defined(BOOST_USER_CONFIG) && !defined(BOOST_NO_USER_CONFIG)
+ #  define BOOST_USER_CONFIG <boost/config/user.hpp>
