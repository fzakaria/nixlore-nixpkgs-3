From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fleet: enable structuredAttrs
Date: Tue, 22 Dec 2026 11:03:14 +0000
Message-ID: <605951.patch.f60e6dc36051@nixpkgs.nixlore.dev>
In-Reply-To: <605951@nixpkgs.nixlore.dev>
References: <605951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605951/commits/f60e6dc36051bfa6faf51592b516887753fc2268
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fleet/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fl/fleet/package.nix b/pkgs/by-name/fl/fleet/package.nix
index 777e7012ced6..0bb9f68ae72e 100644
--- a/pkgs/by-name/fl/fleet/package.nix
+++ b/pkgs/by-name/fl/fleet/package.nix
@@ -24,6 +24,8 @@ let
     pname = "${pname}-frontend";
     inherit version src;
 
+    __structuredAttrs = true;
+
     nativeBuildInputs = [
       yarnConfigHook
       yarnBuildHook
@@ -35,7 +37,7 @@ let
       hash = "sha256-yKTz9aGcrcgopyqF3QUMX9sdJHEWRx8UfMUoiDhGDJY=";
     };
 
-    NODE_ENV = "production";
+    env.NODE_ENV = "production";
     yarnBuildScript = "webpack";
 
     preBuild = ''
@@ -58,6 +60,8 @@ in
 buildGoModule (finalAttrs: {
   inherit pname version src;
 
+  __structuredAttrs = true;
+
   vendorHash = "sha256-FIPWgHmiqfeXhhMc4DsZed/ajQnhEuD1DMXe/88lG+I=";
 
   subPackages = [
