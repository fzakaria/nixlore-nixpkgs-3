From: "sb" <burgr@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] enpass: 6.11.13.1957 -> 6.12.6.2258
Date: Thu, 17 Dec 2026 15:53:39 +0000
Message-ID: <603821.patch.9c5c66f01359@nixpkgs.nixlore.dev>
In-Reply-To: <603821@nixpkgs.nixlore.dev>
References: <603821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603821/commits/9c5c66f0135966d4dc2c11de6d5676e6612b9b10
X-GitHub-Login: burgr033
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bump

(cherry picked from commit 19d7e81db4b0e88fd74840510759aac45813e4a9)
---
 pkgs/by-name/en/enpass/data.json   | 6 +++---
 pkgs/by-name/en/enpass/package.nix | 8 ++++++++
 2 files changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/en/enpass/data.json b/pkgs/by-name/en/enpass/data.json
index 346e0238da99..76c9272206e2 100644
--- a/pkgs/by-name/en/enpass/data.json
+++ b/pkgs/by-name/en/enpass/data.json
@@ -1,8 +1,8 @@
 {
   "amd64": {
-    "path": "pool/main/e/enpass/enpass_6.11.13.1957_amd64.deb",
-    "sha256": "2d8c90643851591aff41057b380a7e87bb839bf5c5aa0ca1456144e9996c902a",
-    "version": "6.11.13.1957"
+    "path": "pool/main/e/enpass/enpass_6.12.6.2258_amd64.deb",
+    "sha256": "a98d2ff0d6ad392311022453598e59dcc2b9042cf9a001f0bf35e95aed5c3457",
+    "version": "6.12.6.2258"
   },
   "i386": {
     "path": "pool/main/e/enpass/enpass_5.6.9_i386.deb",
diff --git a/pkgs/by-name/en/enpass/package.nix b/pkgs/by-name/en/enpass/package.nix
index 2043123a09a6..ee6deda6c7a9 100644
--- a/pkgs/by-name/en/enpass/package.nix
+++ b/pkgs/by-name/en/enpass/package.nix
@@ -34,6 +34,10 @@
   libgbm,
   xz,
   libxkbcommon,
+  wayland,
+  libpsl,
+  gdk-pixbuf,
+  brotli,
 }:
 
 let
@@ -80,6 +84,10 @@ let
     libxcb-render-util # libxcb-render-util.so.0
     xz
     libxkbcommon
+    wayland
+    libpsl
+    gdk-pixbuf
+    brotli
   ];
   package = stdenv.mkDerivation {
 
