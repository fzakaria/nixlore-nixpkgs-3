From: "Ioannis Koutras" <ioannis.koutras@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/traefik: make config deep mergeable
Date: Tue, 31 Dec 2019 01:00:56 +0000
Message-ID: <76723.patch.1f61fbf3260d@nixpkgs.nixlore.dev>
In-Reply-To: <76723@nixpkgs.nixlore.dev>
References: <76723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76723/commits/1f61fbf3260dc01afd4d44d309aef682d3558fb3
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/traefik.nix | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
index 436136f4736a..4ab7307c3b67 100644
--- a/nixos/modules/services/web-servers/traefik.nix
+++ b/nixos/modules/services/web-servers/traefik.nix
@@ -4,6 +4,20 @@ with lib;
 
 let
   cfg = config.services.traefik;
+  jsonValue = with types;
+    let
+      valueType = nullOr (oneOf [
+        bool
+        int
+        float
+        str
+        (lazyAttrsOf valueType)
+        (listOf valueType)
+      ]) // {
+        description = "JSON value";
+        emptyValue.value = { };
+      };
+    in valueType;
   dynamicConfigFile = if cfg.dynamicConfigFile == null then
     pkgs.runCommand "config.toml" {
       buildInputs = [ pkgs.remarshal ];
@@ -52,7 +66,7 @@ in {
       description = ''
         Static configuration for Traefik.
       '';
-      type = types.attrs;
+      type = jsonValue;
       default = { entryPoints.http.address = ":80"; };
       example = {
         entryPoints.web.address = ":8080";
@@ -76,7 +90,7 @@ in {
       description = ''
         Dynamic configuration for Traefik.
       '';
-      type = types.attrs;
+      type = jsonValue;
       default = { };
       example = {
         http.routers.router1 = {
