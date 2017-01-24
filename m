From: "Maarten Hoogendoorn" <maarten@moretea.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] Introduce concept of NixOS support states
Date: Tue, 24 Jan 2017 14:25:19 +0000
Message-ID: <22096.patch.c332e15373c2@nixpkgs.nixlore.dev>
In-Reply-To: <22096@nixpkgs.nixlore.dev>
References: <22096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22096/commits/c332e15373c22757da9ecdfff656afcdf85a7b9b
X-GitHub-Login: moretea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Each NixOS branch will have a .version-state.nix file, which will have
an attribute "state" that is either set to "supported", "deprecated"
or "unsupported".

If the state is not equal to "supported", a warning will be generated.

Optionally, it can include a "description" attribute that can be used
to communicate to the end user. E.g. how to upgrade to the newer
release.
---
 .version-state.nix                        |  3 +
 nixos/doc/manual/development/releases.xml |  7 ++-
 nixos/modules/misc/version.nix            | 67 ++++++++++++-----------
 3 files changed, 41 insertions(+), 36 deletions(-)
 create mode 100644 .version-state.nix

diff --git a/.version-state.nix b/.version-state.nix
new file mode 100644
index 000000000000..7c937f600e96
--- /dev/null
+++ b/.version-state.nix
@@ -0,0 +1,3 @@
+{
+  state = "supported";
+}
diff --git a/nixos/doc/manual/development/releases.xml b/nixos/doc/manual/development/releases.xml
index d17025cdbf09..9066bd8d74ea 100755
--- a/nixos/doc/manual/development/releases.xml
+++ b/nixos/doc/manual/development/releases.xml
@@ -193,9 +193,10 @@
     <itemizedlist spacing="compact">
       <listitem>
         <para>
-          Mark the old stable as <literal>deprecated</literal> or <literal>unsupported</literal> by running
-          <literal>echo 'deprecated' &gt; .version-unsupported-state</literal>
-          in the root of the git repository.
+          Mark the old stable as <literal>deprecated</literal> or <literal>unsupported</literal> by updating
+          the <literal>state</literal> field in the <literal>.version-state.nix</literal> file to
+          the desired state. It's recommended to also add a <literal>description</literal> field in that file
+          to give the user instructions on how to actually upgrade.
         </para>
         <para>
           Whether or not the old stable should be marked deprecated or unsupported depends on
diff --git a/nixos/modules/misc/version.nix b/nixos/modules/misc/version.nix
index 32c5449f20f9..7b24a81e4e10 100644
--- a/nixos/modules/misc/version.nix
+++ b/nixos/modules/misc/version.nix
@@ -7,7 +7,7 @@ let
 
   releaseFile     = "${toString pkgs.path}/.version";
   suffixFile      = "${toString pkgs.path}/.version-suffix";
-  unsupportedFile = "${toString pkgs.path}/.version-unsupported-state.nix";
+  nixosState      = import "${toString pkgs.path}/.version-state.nix";
   revisionFile    = "${toString pkgs.path}/.git-revision";
   gitRepo         = "${toString pkgs.path}/.git";
   gitCommitId     = lib.substring 0 7 (commitIdFromGitRepo gitRepo);
@@ -61,34 +61,34 @@ in
       description = "The NixOS version suffix (e.g. <literal>1160.f2d4ee1</literal>).";
     };
 
-    nixosIsSupportedVersion = mkOption {
-      readOnly = true;
-      internal = true;
-      type = types.bool;
-      default = ! (pathExists unsupportedFile);
-      description = "Whether or not this version of NixOS is still supported.";
-    };
-
-    nixosUnsupportedState = mkOption {
-      readOnly = true;
-      internal = true;
-      type = types.nullOr (types.enum ["deprecated" "unsupported"]);
-      default = if pathExists unsupportedFile
-                then (import unsupportedFile).state
-                else null;
-      description = "In which way the current version is not supported.";
-      example = literalExample "deprecated";
-    };
-
-    nixosUnsupportedStateDescription = mkOption {
-      readOnly = true;
-      internal = true;
-      type = types.nullOr types.str;
-      default = if pathExists unsupportedFile
-                then (import unsupportedFile).description
-                else null;
-      description = "In which way the current version is not supported.";
-      example = literalExample "deprecated";
+    nixosState = rec {
+      isSupported = mkOption {
+        readOnly = true;
+        internal = true;
+        type = types.bool;
+        default = nixosState.state == "supported";
+        description = "Whether or not this version of NixOS is still supported.";
+      };
+
+      state = mkOption {
+        readOnly = true;
+        internal = true;
+        type = types.nullOr (types.enum ["supported" "deprecated" "unsupported"]);
+        default = nixosState.state;
+        description = "In which way the current version is, or is not supported.";
+        example = literalExample "deprecated";
+      };
+
+      description = mkOption {
+        readOnly = true;
+        internal = true;
+        type = types.nullOr types.str;
+        default = if (nixosState ? description)
+                  then nixosState.description
+                  else null;
+        description = "In which way the current version is not supported.";
+        example = literalExample "deprecated";
+      };
     };
 
     nixosRevision = mkOption {
@@ -117,10 +117,10 @@ in
 
   config = {
 
-    warnings = if !cfg.nixosIsSupportedVersion then [
+    warnings = if !cfg.nixosState.isSupported then [
       ''
-        NixOS version ${cfg.nixosRelease} is ${cfg.nixosUnsupportedState}.
-        ${cfg.nixosUnsupportedStateDescription}''
+        NixOS version ${cfg.nixosRelease} is ${cfg.nixosState.state}.
+        ${cfg.nixosState.description}''
     ] else [] ;
 
     system = {
@@ -149,7 +149,8 @@ in
         HOME_URL="https://nixos.org/"
         SUPPORT_URL="https://nixos.org/nixos/support.html"
         BUG_REPORT_URL="https://github.com/NixOS/nixpkgs/issues"
-        SUPPORTED=${toString config.system.nixosIsSupportedVersion}
+        IS_SUPPORTED=${toString config.system.nixosState.isSupported}
+        SUPPORT_STATE=${toString config.system.nixosState.state}
       '';
 
   };
