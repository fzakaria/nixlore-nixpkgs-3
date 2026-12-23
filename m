From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openobserve{,-ee}: 1.2.0 -> 1.3.0
Date: Wed, 23 Dec 2026 11:15:31 +0000
Message-ID: <606356.patch.ded1b037bb2c@nixpkgs.nixlore.dev>
In-Reply-To: <606356@nixpkgs.nixlore.dev>
References: <606356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606356/commits/ded1b037bb2ca8865230280a58a17bdee40df3d0
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openobserve/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/op/openobserve/package.nix b/pkgs/by-name/op/openobserve/package.nix
index 48108cf13e1d..a2367566ba58 100644
--- a/pkgs/by-name/op/openobserve/package.nix
+++ b/pkgs/by-name/op/openobserve/package.nix
@@ -24,7 +24,7 @@
 }:
 
 let
-  version = "1.2.0";
+  version = "1.3.0";
   updateScript = gitUpdater {
     rev-prefix = "v";
     ignoredVersions = "rc";
@@ -49,7 +49,7 @@ if enableEnterprise then
 
     src = fetchurl {
       url = "https://downloads.openobserve.ai/releases/o2-enterprise/v${finalAttrs.version}/openobserve-ee-v${finalAttrs.version}-linux-amd64-musl.tar.gz";
-      hash = "sha256-a8udqt8H6slQBag5o6Lx/0QQIBvxpFbd9dGE0XnZIkc=";
+      hash = "sha256-LTZYvKM8KVzKxVqYKsQywZsjmweX+dzx0rLXfFF3Ob4=";
     };
 
     # The tarball is a single flat `openobserve` binary.
@@ -81,7 +81,7 @@ if enableEnterprise then
         free = false;
         redistributable = false;
       };
-      platforms = lib.intersectLists lib.platforms.x86_64 lib.platforms.linux;
+      platforms = [ "x86_64-linux" ];
     };
   })
 else
@@ -91,8 +91,8 @@ else
       o2Datasource = fetchFromGitHub {
         owner = "openobserve";
         repo = "o2-datasource";
-        rev = "700dcc51f6cb3aff32c5ef1733008456e14d0f38";
-        hash = "sha256-ABHaWgZeCbWH+NjQ2B4Z8VIcYl9UNTdGbwnna7QbY1w=";
+        rev = "48b61cf1c54590e9c43988c826a8925221d47811";
+        hash = "sha256-vJgiyiMvClTVp4417fi2HSs+Flq+9b8mh31NljR+QqY=";
       };
 
       web = buildNpmPackage {
@@ -101,7 +101,7 @@ else
 
         sourceRoot = "${finalAttrs.src.name}/web";
 
-        npmDepsHash = "sha256-9ToTuJFQf4i+A3ehS9UuVCnSToe8tN+mgrA69iD0Uro=";
+        npmDepsHash = "sha256-GQTwaeyYTooONb/vvBbghthhYInvtJqWijQk++38lA4=";
 
         preBuild = ''
           mkdir -p src/assets/ai-datasource-content/generated
@@ -142,7 +142,7 @@ else
         owner = "openobserve";
         repo = "openobserve";
         tag = "v${finalAttrs.version}";
-        hash = "sha256-mJRhcrwpnDFE/XDQLB2ETC4095o3e5sqtPl6c0COji8=";
+        hash = "sha256-2OtYLut25bOD/TAluIv7OAHvzGBWtd49lWTax7HG5K4=";
         postFetch = ''
           ${lib.getExe npm-lockfile-fix} $out/web/package-lock.json
         '';
@@ -168,7 +168,7 @@ else
         cp -r ${web}/share/openobserve-ui web/dist
       '';
 
-      cargoHash = "sha256-vhBGsAsk+FqQE671HyMqDKd/TFgcMNLkG7hIVBSBTNs=";
+      cargoHash = "sha256-kWOqMZmgBxu8v8aCDV2d2c9U7uaTLDjzCMrYqnl/ttY=";
 
       nativeBuildInputs = [
         pkg-config
