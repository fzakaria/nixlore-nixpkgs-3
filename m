From: "Ding Xiang Fei" <dingxiangfei2009@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/33] fix resource-types type
Date: Wed, 09 Jan 2019 07:45:24 +0000
Message-ID: <53691.patch.3a32cb150d3b@nixpkgs.nixlore.dev>
In-Reply-To: <53691@nixpkgs.nixlore.dev>
References: <53691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53691/commits/3a32cb150d3b1e55baa779d08cd424661a1465e7
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../continuous-integration/concourse/worker.nix    | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/concourse/worker.nix b/nixos/modules/services/continuous-integration/concourse/worker.nix
index 4840f13e7b08..613a7f846710 100644
--- a/nixos/modules/services/continuous-integration/concourse/worker.nix
+++ b/nixos/modules/services/continuous-integration/concourse/worker.nix
@@ -1,10 +1,16 @@
 { config, lib, pkgs, ... }:
 with lib;
 let
-  cfg = config.services.concourse-worker;
+  cfg_ = config.services.concourse-worker;
   garden-runc = pkgs.garden-runc.override {
-    extractDir = cfg.asset-dir;
+    extractDir = cfg_.asset-dir;
   };
+in let
+   cfg = cfg_ // (
+     if isNull cfg_.resource-types then
+       { resource-types = "${pkgs.concourse.resourceDir}"; }
+     else
+       {});
 in
 {
   options = {
@@ -160,8 +166,8 @@ in
       };
 
       resource-types = mkOption {
-        default = "${pkgs.concourse.resourceDir}";
-        type = with types; attrsOf str;
+        default = null;
+        type = with types; nullOr str;
         example = "/tmp/assets";
         description = ''
           Specifies a directory containing the default set of `concourse` resource types.
