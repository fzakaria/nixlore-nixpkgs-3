From: "Ding Xiang Fei" <dingxiangfei2009@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/33] make garden and asset dir overridable
Date: Wed, 09 Jan 2019 07:45:22 +0000
Message-ID: <53691.patch.092b46ffc242@nixpkgs.nixlore.dev>
In-Reply-To: <53691@nixpkgs.nixlore.dev>
References: <53691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53691/commits/092b46ffc2427a2c449ac4543a0cc83cfc22de2e
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../concourse/worker.nix                      | 33 ++++++++++++++-----
 1 file changed, 24 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/concourse/worker.nix b/nixos/modules/services/continuous-integration/concourse/worker.nix
index f42341604c26..af5b4759970f 100644
--- a/nixos/modules/services/continuous-integration/concourse/worker.nix
+++ b/nixos/modules/services/continuous-integration/concourse/worker.nix
@@ -2,6 +2,9 @@
 with lib;
 let
   cfg = config.services.concourse-worker;
+  garden-runc = pkgs.garden-runc.override {
+    extractDir = cfg.asset-dir;
+  };
 in
 {
   options = {
@@ -146,16 +149,30 @@ in
           Specifies the extra environment variables supplied to `concourse web` invocation.
         '';
       };
+
+      garden-bin = mkOption {
+        default = "${garden-runc}/bin/gdn";
+        type = with types; attrsOf str;
+        example = [ "/bin/gdn" ];
+        description = ''
+          Specifies the `gdn` executable location.
+        '';
+      };
+
+      resource-types = mkOption {
+        default = "${pkgs.concourse.resourceDir}";
+        type = with types; attrsOf str;
+        example = "/tmp/assets";
+        description = ''
+          Specifies a directory containing the default set of `concourse` resource types.
+        '';
+      };
     };
   };
 
   #### implementation
   config =
   let
-    garden-runc = pkgs.garden-runc.override {
-      extractDir = cfg.asset-dir;
-    };
-
     tryEvalListArg = name: value:
       if isList value then
         concatMap (value: [ "--${name}" value ]) value
@@ -190,11 +207,9 @@ in
           "tsa-public-key"
           "tsa-worker-private-key"
           "work-dir"
-        ]
-      ++ [
-        "--garden-bin" "${garden-runc}/bin/gdn"
-        "--resource-types" "${pkgs.concourse.resourceDir}"
-      ];
+          "garden-bin"
+          "resource-types"
+        ];
 
     args = concatStringsSep " " (map escapeShellArgs [regularArgs extraArgs extraFlags]);
   in
