From: "Ding Xiang Fei" <dingxiangfei2009@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/19] support boolean flags
Date: Wed, 09 Jan 2019 06:49:48 +0000
Message-ID: <53690.patch.938161242e8d@nixpkgs.nixlore.dev>
In-Reply-To: <53690@nixpkgs.nixlore.dev>
References: <53690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53690/commits/938161242e8d76cef4a0400cb949d68f3b60e127
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../continuous-integration/concourse/web.nix       | 14 +++++++++++++-
 .../continuous-integration/concourse/worker.nix    | 14 +++++++++++++-
 2 files changed, 26 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/concourse/web.nix b/nixos/modules/services/continuous-integration/concourse/web.nix
index 87369efd8de3..6ade5faedbaa 100644
--- a/nixos/modules/services/continuous-integration/concourse/web.nix
+++ b/nixos/modules/services/continuous-integration/concourse/web.nix
@@ -151,6 +151,16 @@ in
         '';
       };
 
+      extraFlags = mkOption {
+        default = [];
+        type = with types; listOf str;
+        example = [ "vault-insecure-skip-verify" ];
+        description = ''
+          Specifies the extra flags supplied to `concourse web` invocation.
+          These flags are command line arguments that does not supply any value and acts like switches.
+        '';
+      };
+
       environment = mkOption {
         default = {};
         type = with types; attrsOf str;
@@ -170,6 +180,8 @@ in
   #### implementation
   config =
   let
+    extraFlags =
+      map (flag: "--${flag}") cfg.extraFlags;
     extraArgs =
       concatMap
         (x: x)
@@ -198,7 +210,7 @@ in
           [ "--postgres-socket" cfg.postgres-socket ]
       )
       ++ optionals (!isNull cfg.postgres-password) [ "--postgres-password" cfg.postgres-password ];
-    args = concatStringsSep " " (map escapeShellArgs [regularArgs extraArgs]);
+    args = concatStringsSep " " (map escapeShellArgs [regularArgs extraArgs extraFlags]);
   in
     mkIf cfg.enable {
       users.groups = optional (cfg.group == "concourse") {
diff --git a/nixos/modules/services/continuous-integration/concourse/worker.nix b/nixos/modules/services/continuous-integration/concourse/worker.nix
index e4d4141f6ffb..c662344dcb04 100644
--- a/nixos/modules/services/continuous-integration/concourse/worker.nix
+++ b/nixos/modules/services/continuous-integration/concourse/worker.nix
@@ -123,6 +123,16 @@ in
         '';
       };
 
+      extraFlags = mkOption {
+        default = [];
+        type = with types; listOf str;
+        example = [ "garden-dns-proxy-enable" ];
+        description = ''
+          Specifies the extra flags supplied to `concourse worker` invocation.
+          These flags are command line arguments that does not supply any value and acts like switches.
+        '';
+      };
+
       environment = mkOption {
         default = {};
         type = with types; attrsOf str;
@@ -145,6 +155,8 @@ in
     garden-runc = pkgs.garden-runc.override {
       extractDir = cfg.asset-dir;
     };
+    extraFlags =
+      map (flag: "--${flag}") cfg.extraFlags;
     extraArgs =
       concatMap
         (x: x)
@@ -175,7 +187,7 @@ in
         "--garden-bin" "${garden-runc}/bin/gdn"
         "--resource-types" "${pkgs.concourse.resourceDir}"
       ];
-    args = concatStringsSep " " (map escapeShellArgs [regularArgs extraArgs]);
+    args = concatStringsSep " " (map escapeShellArgs [regularArgs extraArgs extraFlags]);
   in
     mkIf cfg.enable {
       systemd.services.concourse-worker = {
