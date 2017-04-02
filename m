From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nomacs: use fetchurl instead of fetchFromGitHub
Date: Sun, 02 Apr 2017 23:34:17 +0000
Message-ID: <24580.patch.248b302a61ca@nixpkgs.nixlore.dev>
In-Reply-To: <24580@nixpkgs.nixlore.dev>
References: <24580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24580/commits/248b302a61cac814ca9057318636b006a35feff2
X-GitHub-Login: ahmedtd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/nomacs/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/graphics/nomacs/default.nix b/pkgs/applications/graphics/nomacs/default.nix
index b6adb4a6fcc3..0f0e0984a873 100644
--- a/pkgs/applications/graphics/nomacs/default.nix
+++ b/pkgs/applications/graphics/nomacs/default.nix
@@ -1,5 +1,5 @@
 { stdenv
-, fetchurl
+, fetchFromGitHub
 , cmake
 , makeWrapper
 , pkgconfig
@@ -19,10 +19,11 @@
 
 stdenv.mkDerivation rec {
   version = "3.4";
-  src = fetchurl {
-    url = "https://github.com/nomacs/nomacs/archive/${version}.tar.gz";
-    sha256 = "552eda88aedea48831ce354095e3aad47892b4b5029f424171bedb68271c2a2f";
-    sha512 = "67a1b57971dc373d5a3be75b7deaff6702893252568eef135903754b2465416a58b40f18f55cf2994c8c3853ae96b82506c1caf26b0e645c20179a9cd81c0d36";
+  src = fetchFromGitHub {
+    owner = "nomacs";
+    repo = "nomacs";
+    rev = "3.4";
+    sha256 = "1l7q85dsiss0ix25niybj27zx1ssd439mwj449rxixa351cg1r2z";
   };
 
   name = "nomacs-${version}";
