From: "Samuel W. Flint" <swflint@flintfam.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] x11idle: update rev, sha256, mark as fetching submodules
Date: Mon, 26 Feb 2018 15:50:07 +0000
Message-ID: <35676.patch.61947eb5d562@nixpkgs.nixlore.dev>
In-Reply-To: <35676@nixpkgs.nixlore.dev>
References: <35676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35676/commits/61947eb5d562ac9681c63f2978ac105e3b7f9135
X-GitHub-Login: swflint
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/x11idle/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/x11idle/default.nix b/pkgs/tools/misc/x11idle/default.nix
index 0cc93331bbd8..1c1c5abb5c26 100644
--- a/pkgs/tools/misc/x11idle/default.nix
+++ b/pkgs/tools/misc/x11idle/default.nix
@@ -1,12 +1,13 @@
 { stdenv, xlibs, fetchgit, libXScrnSaver, libX11 }:
 
 stdenv.mkDerivation {
-  name = "x11idle-unstable-2018-02-26";
+  name = "x11idle-unstable-2018-06-16";
 
   src = fetchgit {
     url = "https://code.orgmode.org/bzg/org-mode.git";
-    rev = "a23be068f64879310fae3d34ebf4cc6b8aaaa4d7";
-    sha256 = "1nn3zqaj43lx5xr2s1dw6ah1sdjy6mz2zsx993p4j58qnb13lvdr";
+    rev = "54abd0f0ead0c98206eb551f639bc3cc727b71b2";
+    sha256 = "08fc8r0krk5awb121a0x3azqx2az6xnbs0yj74d25fja0n2ap7q8";
+    fetchSubmodules = true;
   };
 
   buildInputs = [ libXScrnSaver libX11 ];
