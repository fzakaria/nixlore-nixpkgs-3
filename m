From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] monero-gui: blind darwin fix
Date: Tue, 03 Apr 2018 20:38:53 +0000
Message-ID: <38408.patch.dff0404d8dc6@nixpkgs.nixlore.dev>
In-Reply-To: <38408@nixpkgs.nixlore.dev>
References: <38408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38408/commits/dff0404d8dc63591324da5668864f48c99cdd1a0
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/altcoins/monero-gui/default.nix | 3 ++-
 pkgs/top-level/all-packages.nix                   | 1 +
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/altcoins/monero-gui/default.nix b/pkgs/applications/altcoins/monero-gui/default.nix
index 2aff86ae1d38..5aef30c25dd3 100644
--- a/pkgs/applications/altcoins/monero-gui/default.nix
+++ b/pkgs/applications/altcoins/monero-gui/default.nix
@@ -6,6 +6,7 @@
 , qtwebengine, qtx11extras, qtxmlpatterns
 , monero, unbound, readline, boost, libunwind
 , pcsclite, zeromq, cppzmq, pkgconfig
+, CoreData
 }:
 
 with stdenv.lib;
@@ -30,7 +31,7 @@ stdenv.mkDerivation rec {
     qtxmlpatterns monero unbound readline
     boost libunwind pcsclite zeromq cppzmq
     makeWrapper
-  ];
+  ] ++ stdenv.lib.optional stdenv.isDarwin CoreData;
 
   patches = [
     ./move-log-file.patch
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 62ad5f27dfe7..b085adaa047d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16706,6 +16706,7 @@ with pkgs;
   };
 
   monero-gui = libsForQt5.callPackage ../applications/altcoins/monero-gui {
+    inherit (darwin.apple_sdk.frameworks) CoreData;
     boost = boost15x;
   };
 
