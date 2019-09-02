From: "Milan" <me@pbb.lc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] qutebrowser: use qt515 (#97586)
Date: Mon, 02 Sep 2019 12:12:14 +0000
Message-ID: <67942.patch.c1a0dfadea3c@nixpkgs.nixlore.dev>
In-Reply-To: <67942@nixpkgs.nixlore.dev>
References: <67942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67942/commits/c1a0dfadea3c0f56d5213a677dbbd7b3e89ee98f
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix    | 7 ++++++-
 pkgs/top-level/python-packages.nix | 7 ++-----
 2 files changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f254f56027db..ae19e77cadb8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22776,7 +22776,12 @@ in
 
   quodlibet-xine-full = quodlibet-full.override { xineBackend = true; tag = "-xine-full"; };
 
-  qutebrowser = libsForQt514.callPackage ../applications/networking/browsers/qutebrowser { };
+  qutebrowser = libsForQt515.callPackage ../applications/networking/browsers/qutebrowser {
+    python3Packages = python3Packages.override {
+      qt5 = qt515;
+      libsForQt5 = libsForQt515;
+    };
+  };
 
   rabbitvcs = callPackage ../applications/version-management/rabbitvcs {};
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 71723b1b2d87..610e50fe84d0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9,16 +9,13 @@
 { pkgs
 , stdenv
 , python
+, qt5
+, libsForQt5
 , overrides ? (self: super: {})
 }:
 
 with pkgs.lib;
 
-let
-  qt5 = pkgs.qt514;
-  libsForQt5 = pkgs.libsForQt514;
-in
-
 let
   packages = ( self:
 
