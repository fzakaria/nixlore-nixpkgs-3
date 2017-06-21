From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] qttools: move qdbusviewer to runtime output
Date: Wed, 21 Jun 2017 13:58:51 +0000
Message-ID: <26748.patch.7237452d10fb@nixpkgs.nixlore.dev>
In-Reply-To: <26748@nixpkgs.nixlore.dev>
References: <26748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26748/commits/7237452d10fb1bd78d405e57a8af88eb5df77504
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-5/5.6/qttools/default.nix | 1 +
 pkgs/development/libraries/qt-5/5.8/qttools/default.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/qt-5/5.6/qttools/default.nix b/pkgs/development/libraries/qt-5/5.6/qttools/default.nix
index d72d7b6c64cb..57b1b46a9c5d 100644
--- a/pkgs/development/libraries/qt-5/5.6/qttools/default.nix
+++ b/pkgs/development/libraries/qt-5/5.6/qttools/default.nix
@@ -6,6 +6,7 @@ qtSubmodule {
   patches = copyPathsToStore (lib.readPathsFromFile ./. ./series);
   postFixup = ''
     moveToOutput "bin/qdbus" "$out"
+    moveToOutput "bin/qdbusviewer" "$out"
     moveToOutput "bin/qtpaths" "$out"
   '';
 }
diff --git a/pkgs/development/libraries/qt-5/5.8/qttools/default.nix b/pkgs/development/libraries/qt-5/5.8/qttools/default.nix
index 8c231271607c..012e8bca75d3 100644
--- a/pkgs/development/libraries/qt-5/5.8/qttools/default.nix
+++ b/pkgs/development/libraries/qt-5/5.8/qttools/default.nix
@@ -10,6 +10,7 @@ qtSubmodule {
   # qmake moves all binaries to $dev in preFixup
   postFixup = ''
     moveToOutput "bin/qdbus" "$bin"
+    moveToOutput "bin/qdbusviewer" "$bin"
     moveToOutput "bin/qtpaths" "$bin"
   '';
 }
