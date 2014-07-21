From: "Sven Keidel" <svenkeidel@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] added platform meta information to gpodder
Date: Mon, 21 Jul 2014 19:44:31 +0000
Message-ID: <3338.patch.4ef371e1f6e8@nixpkgs.nixlore.dev>
In-Reply-To: <3338@nixpkgs.nixlore.dev>
References: <3338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3338/commits/4ef371e1f6e8849f83e19f84285c1f3034d8ae9c
X-GitHub-Login: svenkeidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/gpodder/default.nix             | 1 +
 pkgs/development/python-modules/mygpoclient/default.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/applications/audio/gpodder/default.nix b/pkgs/applications/audio/gpodder/default.nix
index 446cef1e5a5c..19b61ebc76d4 100644
--- a/pkgs/applications/audio/gpodder/default.nix
+++ b/pkgs/applications/audio/gpodder/default.nix
@@ -39,6 +39,7 @@ in buildPythonPackage rec {
     '';
     homepage = "http://gpodder.org/";
     license = "GPLv3";
+    platforms = stdenv.lib.platforms.linux ++ stdenv.lib.platforms.darwin;
     maintainers = [ stdenv.lib.maintainers.skeidel ];
   };
 }
diff --git a/pkgs/development/python-modules/mygpoclient/default.nix b/pkgs/development/python-modules/mygpoclient/default.nix
index 15538538d6b3..d44617883818 100644
--- a/pkgs/development/python-modules/mygpoclient/default.nix
+++ b/pkgs/development/python-modules/mygpoclient/default.nix
@@ -20,6 +20,7 @@ buildPythonPackage rec {
     '';
     homepage = "https://thp.io/2010/mygpoclient/";
     license = "GPLv3";
+    platforms = stdenv.lib.platforms.linux ++ stdenv.lib.platforms.darwin;
     maintainers = [ stdenv.lib.maintainers.skeidel ];
   };
 }
