From: "Maarten Hoogendoorn" <maarten@moretea.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] Parameterize _why_ this release is unsupported
Date: Tue, 24 Jan 2017 14:25:15 +0000
Message-ID: <22096.patch.59f5ff9d59a1@nixpkgs.nixlore.dev>
In-Reply-To: <22096@nixpkgs.nixlore.dev>
References: <22096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22096/commits/59f5ff9d59a1f049906d6636b3f53b0e6dab783e
X-GitHub-Login: moretea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/version.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/misc/version.nix b/nixos/modules/misc/version.nix
index 441664028e1c..274629e89ab4 100644
--- a/nixos/modules/misc/version.nix
+++ b/nixos/modules/misc/version.nix
@@ -7,7 +7,7 @@ let
 
   releaseFile     = "${toString pkgs.path}/.version";
   suffixFile      = "${toString pkgs.path}/.version-suffix";
-  unsupportedFile = "${toString pkgs.path}/.version-is-unsupported";
+  unsupportedFile = "${toString pkgs.path}/.version-unsupported-state";
   revisionFile    = "${toString pkgs.path}/.git-revision";
   gitRepo         = "${toString pkgs.path}/.git";
   gitCommitId     = lib.substring 0 7 (commitIdFromGitRepo gitRepo);
@@ -69,6 +69,17 @@ in
       description = "Whether or not this version of NixOS is still supported.";
     };
 
+    nixosUnsupportedState = mkOption {
+      readOnly = true;
+      internal = true;
+      type = types.nullOr (types.enum ["deprecated" "unsupported"]);
+      default = if pathExists unsupportedFile
+                then fileContents unsupportedFile
+                else null;
+      description = "In which way the current version is not supported.";
+      example = literalExample "deprecated";
+    };
+
     nixosRevision = mkOption {
       internal = true;
       type = types.str;
@@ -96,7 +107,7 @@ in
   config = {
 
     warnings = if !cfg.nixosIsSupportedVersion then [
-      "NixOS version ${cfg.nixosRelease} is deprecated"
+      "NixOS version ${cfg.nixosRelease} is ${cfg.nixosUnsupportedState}"
     ] else [] ;
 
     system = {
