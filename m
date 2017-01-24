From: "Maarten Hoogendoorn" <maarten@moretea.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] Convert unsupported state file to .nix + added description
Date: Tue, 24 Jan 2017 14:25:18 +0000
Message-ID: <22096.patch.0f71ab1ef56c@nixpkgs.nixlore.dev>
In-Reply-To: <22096@nixpkgs.nixlore.dev>
References: <22096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22096/commits/0f71ab1ef56c7236c8f246b21875567d9fd67dba
X-GitHub-Login: moretea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/version.nix | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/misc/version.nix b/nixos/modules/misc/version.nix
index 274629e89ab4..32c5449f20f9 100644
--- a/nixos/modules/misc/version.nix
+++ b/nixos/modules/misc/version.nix
@@ -7,7 +7,7 @@ let
 
   releaseFile     = "${toString pkgs.path}/.version";
   suffixFile      = "${toString pkgs.path}/.version-suffix";
-  unsupportedFile = "${toString pkgs.path}/.version-unsupported-state";
+  unsupportedFile = "${toString pkgs.path}/.version-unsupported-state.nix";
   revisionFile    = "${toString pkgs.path}/.git-revision";
   gitRepo         = "${toString pkgs.path}/.git";
   gitCommitId     = lib.substring 0 7 (commitIdFromGitRepo gitRepo);
@@ -74,7 +74,18 @@ in
       internal = true;
       type = types.nullOr (types.enum ["deprecated" "unsupported"]);
       default = if pathExists unsupportedFile
-                then fileContents unsupportedFile
+                then (import unsupportedFile).state
+                else null;
+      description = "In which way the current version is not supported.";
+      example = literalExample "deprecated";
+    };
+
+    nixosUnsupportedStateDescription = mkOption {
+      readOnly = true;
+      internal = true;
+      type = types.nullOr types.str;
+      default = if pathExists unsupportedFile
+                then (import unsupportedFile).description
                 else null;
       description = "In which way the current version is not supported.";
       example = literalExample "deprecated";
@@ -107,7 +118,9 @@ in
   config = {
 
     warnings = if !cfg.nixosIsSupportedVersion then [
-      "NixOS version ${cfg.nixosRelease} is ${cfg.nixosUnsupportedState}"
+      ''
+        NixOS version ${cfg.nixosRelease} is ${cfg.nixosUnsupportedState}.
+        ${cfg.nixosUnsupportedStateDescription}''
     ] else [] ;
 
     system = {
