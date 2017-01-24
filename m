From: "Maarten Hoogendoorn" <maarten@moretea.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] Generate a warning if the version of NixOS is not supported anymore
Date: Tue, 24 Jan 2017 14:25:13 +0000
Message-ID: <22096.patch.c967fff0a942@nixpkgs.nixlore.dev>
In-Reply-To: <22096@nixpkgs.nixlore.dev>
References: <22096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22096/commits/c967fff0a94272e7488b9a918434f7ac8cef37c1
X-GitHub-Login: moretea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/version.nix | 26 ++++++++++++++++++--------
 1 file changed, 18 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/misc/version.nix b/nixos/modules/misc/version.nix
index 7215dfc81bf6..441664028e1c 100644
--- a/nixos/modules/misc/version.nix
+++ b/nixos/modules/misc/version.nix
@@ -5,11 +5,12 @@ with lib;
 let
   cfg = config.system;
 
-  releaseFile  = "${toString pkgs.path}/.version";
-  suffixFile   = "${toString pkgs.path}/.version-suffix";
-  revisionFile = "${toString pkgs.path}/.git-revision";
-  gitRepo      = "${toString pkgs.path}/.git";
-  gitCommitId  = lib.substring 0 7 (commitIdFromGitRepo gitRepo);
+  releaseFile     = "${toString pkgs.path}/.version";
+  suffixFile      = "${toString pkgs.path}/.version-suffix";
+  unsupportedFile = "${toString pkgs.path}/.version-is-unsupported";
+  revisionFile    = "${toString pkgs.path}/.git-revision";
+  gitRepo         = "${toString pkgs.path}/.git";
+  gitCommitId     = lib.substring 0 7 (commitIdFromGitRepo gitRepo);
 in
 
 {
@@ -60,6 +61,14 @@ in
       description = "The NixOS version suffix (e.g. <literal>1160.f2d4ee1</literal>).";
     };
 
+    nixosIsSupportedVersion = mkOption {
+      readOnly = true;
+      internal = true;
+      type = types.bool;
+      default = ! (pathExists unsupportedFile);
+      description = "Whether or not this version of NixOS is still supported.";
+    };
+
     nixosRevision = mkOption {
       internal = true;
       type = types.str;
@@ -86,9 +95,9 @@ in
 
   config = {
 
-    warnings = [
-      "NixOS deprecated"
-    ];
+    warnings = if !cfg.nixosIsSupportedVersion then [
+      "NixOS version ${cfg.nixosRelease} is deprecated"
+    ] else [] ;
 
     system = {
       # These defaults are set here rather than up there so that
@@ -116,6 +125,7 @@ in
         HOME_URL="https://nixos.org/"
         SUPPORT_URL="https://nixos.org/nixos/support.html"
         BUG_REPORT_URL="https://github.com/NixOS/nixpkgs/issues"
+        SUPPORTED=${toString config.system.nixosIsSupportedVersion}
       '';
 
   };
