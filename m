From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/gerrit: add wrapped CLI
Date: Mon, 09 Mar 2020 11:14:49 +0000
Message-ID: <82137.patch.17d73b82b082@nixpkgs.nixlore.dev>
In-Reply-To: <82137@nixpkgs.nixlore.dev>
References: <82137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82137/commits/17d73b82b0823efa641c8dd9fc04f2a0a4599fea
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/gerrit.nix | 28 +++++++++++++++++++++++---
 1 file changed, 25 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/misc/gerrit.nix b/nixos/modules/services/misc/gerrit.nix
index 62d313b23b55..e742d0b637f1 100644
--- a/nixos/modules/services/misc/gerrit.nix
+++ b/nixos/modules/services/misc/gerrit.nix
@@ -6,7 +6,16 @@ let
 
   cfg = config.services.gerrit;
 
-  cmd = "${pkgs.jre_headless}/bin/java -jar ${cfg.package}/webapps/gerrit-${cfg.package.version}.war";
+  gerrit-cli = pkgs.writeShellScriptBin "gerrit" ''
+    set -euo pipefail
+    jvmOpts=(
+      ${lib.escapeShellArgs cfg.jvmOpts}
+    )
+    ${pkgs.jre_headless}/bin/java \
+      "''${jvmOpts[@]}" \
+      -jar ${cfg.package}/webapps/gerrit-${cfg.package.version}.war \
+      "$@"
+  '';
 
   mkPluginSectionName = plugin: ''plugin "${escape [ "\"" ] plugin}"'';
 
@@ -87,11 +96,24 @@ in
         default = {};
       };
 
-    };
+      jvmOpts = mkOption {
+        type = with types; listOf str;
+        default = [];
+        example = [
+          "-Xmx1024m"
+        ];
+        description = ''
+          A list of JVM options to tune the runtime.
 
+          Please refer to the docs (https://help.sonatype.com/repomanager3/installation/configuring-the-runtime-environment)
+          for further information.
+        '';
+      };
+    };
   };
 
   config = mkIf cfg.enable {
+    environment.systemPackages = [ gerrit-cli ];
 
     services.gerrit.settings = {
       gerrit = {
@@ -149,7 +171,7 @@ in
         fi
       '';
 
-      serviceConfig.ExecStart = "${cmd} daemon --init --console-log";
+      serviceConfig.ExecStart = "${gerrit-cli}/bin/gerrit daemon --init --console-log";
     };
 
   };
