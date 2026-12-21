From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] kea: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 13:22:01 +0000
Message-ID: <605532.patch.01542cd712b8@nixpkgs.nixlore.dev>
In-Reply-To: <605532@nixpkgs.nixlore.dev>
References: <605532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605532/commits/01542cd712b8fe07c71c07fcb130e9795aba81c4
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/ke/kea/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ke/kea/package.nix b/pkgs/by-name/ke/kea/package.nix
index 2af1afb42ce8..2dfe50db0a22 100644
--- a/pkgs/by-name/ke/kea/package.nix
+++ b/pkgs/by-name/ke/kea/package.nix
@@ -12,6 +12,7 @@
   python3Packages,
 
   # runtime
+  bashNonInteractive,
   boost,
   log4cplus,
   openssl,
@@ -73,6 +74,9 @@ stdenv.mkDerivation (finalAttrs: {
     done
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     bison
     flex
@@ -84,9 +88,13 @@ stdenv.mkDerivation (finalAttrs: {
   ++ (with python3Packages; [
     sphinx
     sphinx-rtd-theme
-  ]);
+  ])
+  ++ lib.optionals withMysql [
+    libmysqlclient # mariadb_config
+  ];
 
   buildInputs = [
+    bashNonInteractive # Shebangs of keactrl, kea-admin and database scripts
     boost
     log4cplus
     openssl
