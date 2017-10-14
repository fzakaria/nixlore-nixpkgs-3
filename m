From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] squash! [WIP] gitAndTools.git-dit: 0.1.0 -> 0.3.0
Date: Sat, 14 Oct 2017 21:02:03 +0000
Message-ID: <30425.patch.3ca9cd3622b3@nixpkgs.nixlore.dev>
In-Reply-To: <30425@nixpkgs.nixlore.dev>
References: <30425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30425/commits/3ca9cd3622b3e47da10208c618989b0cc1c32f81
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(version 0.4.0 from this commit on)
---
 .../git-and-tools/git-dit/default.nix            | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/version-management/git-and-tools/git-dit/default.nix b/pkgs/applications/version-management/git-and-tools/git-dit/default.nix
index ecf27c1c5f56..bc90fc3a0699 100644
--- a/pkgs/applications/version-management/git-and-tools/git-dit/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git-dit/default.nix
@@ -1,4 +1,5 @@
 { stdenv
+, pkgs
 , fetchFromGitHub
 , rustPlatform
 }:
@@ -7,16 +8,25 @@ with rustPlatform;
 
 buildRustPackage rec {
   name = "git-dit-${version}";
-  version = "0.3.0";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "neithernut";
     repo = "git-dit";
     rev = "v${version}";
-    sha256 = "1xl698ngl0b7hd21917zavxcyba267xcsmri2q5a8mgavyssjazp";
+    sha256 = "1sx6sc2dj3l61gbiqz8vfyhw5w4xjdyfzn1ixz0y8ipm579yc7a2";
   };
 
-  depsSha256 = "19lrj4i6vzmf22r6xg99zcwvzjpiar8pqin1m2nvv78xzxx5yvgb";
+  depsSha256 = "1z2n3z5wkh5z5vc976yscq77fgjszwzwlrp7g17hmsbhzx6x170h";
+
+  buildInputs = with pkgs; [
+    openssl
+    gcc
+    cmake
+    pkgconfig
+    libssh
+    zlib
+  ];
 
   meta = with stdenv.lib; {
     inherit (src.meta) homepage;
