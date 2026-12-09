From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] liblo: 0.35 -> 0.36
Date: Wed, 09 Dec 2026 03:06:27 +0000
Message-ID: <599679.patch.a8a9e6802b34@nixpkgs.nixlore.dev>
In-Reply-To: <599679@nixpkgs.nixlore.dev>
References: <599679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599679/commits/a8a9e6802b34d46de6ee6139f0150b8ddd07bf83
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.2-Sol)
---
 pkgs/by-name/li/liblo/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/liblo/package.nix b/pkgs/by-name/li/liblo/package.nix
index 341c1036f914..cfe4ba4f5147 100644
--- a/pkgs/by-name/li/liblo/package.nix
+++ b/pkgs/by-name/li/liblo/package.nix
@@ -1,20 +1,24 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
+  autoreconfHook,
   doxygen,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "liblo";
-  version = "0.35";
+  version = "0.36";
 
-  src = fetchurl {
-    url = "mirror://sourceforge/liblo/liblo/${finalAttrs.version}/liblo-${finalAttrs.version}.tar.gz";
-    hash = "sha256-msxPflok8zRy6azX5Am3vWgQpG8KHzz+7Ooi1g86rhM=";
+  src = fetchFromGitHub {
+    owner = "radarsat1";
+    repo = "liblo";
+    tag = finalAttrs.version;
+    hash = "sha256-qT8DOkSLXWQkTUGmtPRYa/9mOhfQtm/C+5WCouh+i9E=";
   };
 
   nativeBuildInputs = [
+    autoreconfHook
     doxygen
   ];
 
