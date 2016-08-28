From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] qscreenshot: fix darwin build
Date: Sun, 28 Aug 2016 19:42:43 +0000
Message-ID: <18063.patch.af3829794a72@nixpkgs.nixlore.dev>
In-Reply-To: <18063@nixpkgs.nixlore.dev>
References: <18063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18063/commits/af3829794a72602a59f814d296ca9a1bf557c051
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/qscreenshot/default.nix | 6 ++++--
 pkgs/top-level/all-packages.nix                    | 1 +
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/qscreenshot/default.nix b/pkgs/applications/graphics/qscreenshot/default.nix
index c4f4f6472ed6..277563278b0d 100644
--- a/pkgs/applications/graphics/qscreenshot/default.nix
+++ b/pkgs/applications/graphics/qscreenshot/default.nix
@@ -1,4 +1,5 @@
-{ stdenv, fetchurl, dos2unix, which, qt }:
+{ stdenv, fetchurl, dos2unix, which, qt
+, Carbon ? null }:
 
 stdenv.mkDerivation rec {
   name = "qscreenshot-1.0";
@@ -8,7 +9,8 @@ stdenv.mkDerivation rec {
     sha256 = "1spj5fg2l8p5bk81xsv6hqn1kcrdiy54w19jsfb7g5i94vcb1pcx";
   };
 
-  buildInputs = [ dos2unix which qt ];
+  buildInputs = [ dos2unix which qt ]
+    ++ stdenv.lib.optionals stdenv.isDarwin [ Carbon ];
 
   # Remove carriage returns that cause /bin/sh to abort
   preConfigure = ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 72c2b3638771..a8aaec0f005a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14473,6 +14473,7 @@ in
 
   qscreenshot = callPackage ../applications/graphics/qscreenshot {
     qt = qt4;
+    inherit (darwin.apple_sdk.frameworks) Carbon;
   };
 
   qsynth = callPackage ../applications/audio/qsynth { };
