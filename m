From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libxml2: add libiconv on OpenBSD
Date: Sun, 20 Dec 2026 15:25:04 +0000
Message-ID: <605089.patch.6857639268ed@nixpkgs.nixlore.dev>
In-Reply-To: <605089@nixpkgs.nixlore.dev>
References: <605089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605089/commits/6857639268ed323792bca0fe594040d4a6052b82
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/development/libraries/libxml2/common.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/libxml2/common.nix b/pkgs/development/libraries/libxml2/common.nix
index 072f644112f3..56889c720630 100644
--- a/pkgs/development/libraries/libxml2/common.nix
+++ b/pkgs/development/libraries/libxml2/common.nix
@@ -73,12 +73,12 @@ stdenv'.mkDerivation (finalAttrs: {
   propagatedBuildInputs = [
     findXMLCatalogs
   ]
-  ++
-    lib.optionals
-      (stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isMinGW || stdenv.hostPlatform.isCygwin)
-      [
-        libiconv
-      ]
+  ++ lib.optional (
+    stdenv.hostPlatform.isDarwin
+    || stdenv.hostPlatform.isMinGW
+    || stdenv.hostPlatform.isCygwin
+    || stdenv.hostPlatform.isOpenBSD
+  ) libiconv
   ++ lib.optionals icuSupport [
     icu
   ];
