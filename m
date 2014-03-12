From: "Rickard Nilsson" <rickynils@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] winstone NixOS module: Make it possible to set systemd service name
Date: Wed, 12 Mar 2014 16:58:20 +0000
Message-ID: <1931.patch.b497d13f7bd7@nixpkgs.nixlore.dev>
In-Reply-To: <1931@nixpkgs.nixlore.dev>
References: <1931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1931/commits/b497d13f7bd72056876609b37b4fcfd26457323a
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/winstone.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/winstone.nix b/nixos/modules/services/web-servers/winstone.nix
index 8904745ed17c..33c7e7301182 100644
--- a/nixos/modules/services/web-servers/winstone.nix
+++ b/nixos/modules/services/web-servers/winstone.nix
@@ -13,6 +13,14 @@ let
         internal = true;
       };
 
+      serviceName = mkOption {
+        type = types.str;
+        description = ''
+          The name of the systemd service. By default, it is
+          derived from the winstone instance name.
+        '';
+      };
+
       warFile = mkOption {
         type = types.str;
         description = ''
@@ -72,6 +80,7 @@ let
 
     config = {
       workDir = mkDefault "/run/winstone/${name}";
+      serviceName = mkDefault "winstone-${name}";
     };
   };
 
@@ -113,7 +122,7 @@ in {
 
   config = mkIf (cfg != {}) {
 
-    systemd.services = mapAttrs' (n: c: nameValuePair "winstone-${n}" (mkService c)) cfg;
+    systemd.services = mapAttrs' (n: c: nameValuePair c.serviceName (mkService c)) cfg;
 
   };
 
