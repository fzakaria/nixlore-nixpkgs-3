From: "Ding Xiang Fei" <6884440+dingxiangfei2009@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/33] allow repeating arguments (#3)
Date: Wed, 09 Jan 2019 07:45:13 +0000
Message-ID: <53691.patch.1f00f175d4d0@nixpkgs.nixlore.dev>
In-Reply-To: <53691@nixpkgs.nixlore.dev>
References: <53691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53691/commits/1f00f175d4d0adbe201c3af2f296238c79f4ad98
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../continuous-integration/concourse/web.nix    | 14 ++++++++++----
 .../continuous-integration/concourse/worker.nix | 17 +++++++++++++----
 2 files changed, 23 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/concourse/web.nix b/nixos/modules/services/continuous-integration/concourse/web.nix
index 6ade5faedbaa..6f2e304702d1 100644
--- a/nixos/modules/services/continuous-integration/concourse/web.nix
+++ b/nixos/modules/services/continuous-integration/concourse/web.nix
@@ -138,7 +138,7 @@ in
 
       extraArgs = mkOption {
         default = {};
-        type = with types; attrsOf str;
+        type = with types; attrsOf (either (listOf str) str);
         example = ''
           {
             tsa-bind-ip = "0.0.0.0";
@@ -180,14 +180,20 @@ in
   #### implementation
   config =
   let
+    tryEvalListArg = name: value:
+      if isList value then
+        concatMap (value: [ "--${name}" value ]) value
+      else
+        [ "--${name}" value ];
+
     extraFlags =
       map (flag: "--${flag}") cfg.extraFlags;
+
     extraArgs =
       concatMap
         (x: x)
-        (mapAttrsToList
-          (name: value: [ "--${name}" value])
-          cfg.extraArgs);
+        (mapAttrsToList tryEvalListArg cfg.extraArgs);
+
     regularArgs =
       concatMap
         (arg: [ "--${arg}" cfg.${arg} ])
diff --git a/nixos/modules/services/continuous-integration/concourse/worker.nix b/nixos/modules/services/continuous-integration/concourse/worker.nix
index c662344dcb04..dbb798e69d0a 100644
--- a/nixos/modules/services/continuous-integration/concourse/worker.nix
+++ b/nixos/modules/services/continuous-integration/concourse/worker.nix
@@ -110,7 +110,7 @@ in
 
       extraArgs = mkOption {
         default = {};
-        type = with types; attrsOf str;
+        type = with types; attrsOf (either (listOf str) str);
         example = ''
           {
             tsa-host = "127.0.0.1";
@@ -155,14 +155,21 @@ in
     garden-runc = pkgs.garden-runc.override {
       extractDir = cfg.asset-dir;
     };
+
+    tryEvalListArg = name: value:
+      if isList value then
+        concatMap (value: [ "--${name}" value ]) value
+      else
+        [ "--${name}" value ];
+
     extraFlags =
       map (flag: "--${flag}") cfg.extraFlags;
+
     extraArgs =
       concatMap
         (x: x)
-        (mapAttrsToList
-          (name: value: [ "--${name}" value ])
-          cfg.extraArgs);
+        (mapAttrsToList tryEvalListArg cfg.extraArgs);
+
     maybeArgs =
       concatMap
         (arg: optionals (!isNull cfg.${arg}) [ "--${arg}" cfg.${arg} ])
@@ -170,6 +177,7 @@ in
           "name"
           "team"
         ];
+
     regularArgs =
       concatMap
         (arg: [ "--${arg}" cfg.${arg} ])
@@ -187,6 +195,7 @@ in
         "--garden-bin" "${garden-runc}/bin/gdn"
         "--resource-types" "${pkgs.concourse.resourceDir}"
       ];
+
     args = concatStringsSep " " (map escapeShellArgs [regularArgs extraArgs extraFlags]);
   in
     mkIf cfg.enable {
