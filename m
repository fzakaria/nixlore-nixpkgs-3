From: =?utf-8?q?Richard_Tich=C3=BD?= <tichy@artify.zone>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openttd{,-jgrpp}: fix license meta
Date: Tue, 29 Dec 2026 03:08:08 +0000
Message-ID: <608788.patch.aea906c34b47@nixpkgs.nixlore.dev>
In-Reply-To: <608788@nixpkgs.nixlore.dev>
References: <608788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608788/commits/aea906c34b4733f05541caa0f63b69af4cabdcc3
X-GitHub-Login: ArtifyCZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes the simplified GPLv2-only licensing to what the README.md file
actually states.

https://github.com/OpenTTD/OpenTTD/tree/c86acf0b05839aa7b973bef5f8591a60caa8a13a#30-licensing
---
 pkgs/by-name/op/openttd/package.nix | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openttd/package.nix b/pkgs/by-name/op/openttd/package.nix
index 87c9431b8520..300a869cb7c8 100644
--- a/pkgs/by-name/op/openttd/package.nix
+++ b/pkgs/by-name/op/openttd/package.nix
@@ -187,7 +187,24 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "https://www.openttd.org/";
     changelog = "https://cdn.openttd.org/openttd-releases/${finalAttrs.version}/changelog.md";
-    license = lib.licenses.gpl2Only;
+    license =
+      let
+        inherit (lib.licenses) zlib; # Needs to be qualified due to conflicting name with the package dependency
+      in
+      with lib.licenses;
+      AND [
+        # Multiple licenses apply at once, mostly due to dependency vendoring
+        gpl2Only # the applied license, with some exceptions
+        zlib # src/3rdparty/squirrel, src/3rdparty/md5
+        mit # src/3rdparty/fmt, src/3rdparty/nlohmann, src/3rdparty/opengl, src/3rdparty/openttd_social_integration_api
+        boost # src/3rdparty/catch2
+        unicodeTOU # src/3rdparty/icu
+        (OR [
+          bsd2
+          cc0
+        ]) # src/3rdparty/monocypher
+        asl20 # src/3rdparty/llvm/CheckAtomic.cmake
+      ];
     maintainers = with lib.maintainers; [
       artifycz
       jcumming
