From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] static: support some more libraries
Date: Sun, 24 Feb 2019 07:48:48 +0000
Message-ID: <56281.patch.3cb7e9fffaea@nixpkgs.nixlore.dev>
In-Reply-To: <56281@nixpkgs.nixlore.dev>
References: <56281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56281/commits/3cb7e9fffaea3246dd970d729c8f56ffaa61f6e1
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

adds support for boost, brotli, and libcurl.
---
 pkgs/top-level/static.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
index fe9c04de04cd..fd58c425d23e 100644
--- a/pkgs/top-level/static.nix
+++ b/pkgs/top-level/static.nix
@@ -114,6 +114,10 @@ in {
   boost = super.boost.override {
     enableStatic = true;
     enableShared = false;
+
+    # Don’t use new stdenv for boost because it doesn’t like the
+    # --disable-shared flag
+    stdenv = super.stdenv;
   };
   gmp = super.gmp.override {
     withStatic = true;
@@ -148,4 +152,12 @@ in {
     };
   };
 
+  brotli = super.brotli.override {
+    stdenv = super.stdenv;
+  };
+
+  curl = super.curl.override {
+    gssSupport = false;
+  };
+
 }
