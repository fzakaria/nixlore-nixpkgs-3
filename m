From: "Maarten Hoogendoorn" <maarten@moretea.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Introduce concept of NixOS support states
Date: Tue, 07 Mar 2017 11:11:46 +0000
Message-ID: <23590.patch.23e033901618@nixpkgs.nixlore.dev>
In-Reply-To: <23590@nixpkgs.nixlore.dev>
References: <23590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23590/commits/23e033901618065a7b68e9b016612187c7c50ca6
X-GitHub-Login: moretea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Each NixOS branch will have a .version-state.nix file, which will have
an attribute "state" that is either set to "supported", "deprecated"
or "unsupported".

If the state is not equal to "supported", a warning will be generated
during the building of a system configuration.

Optionally, it can include a "description" attribute that can be used
to communicate extra information to the end user, such as how (s)he
should upgrade to the newer release.
---
 .version-state.nix                        |  4 ++
 nixos/doc/manual/development/releases.xml | 17 +++++++
 nixos/modules/misc/version.nix            | 54 ++++++++++++++++++++---
 3 files changed, 70 insertions(+), 5 deletions(-)
 create mode 100644 .version-state.nix

diff --git a/.version-state.nix b/.version-state.nix
new file mode 100644
index 000000000000..dc0a5fb7f2f0
--- /dev/null
+++ b/.version-state.nix
@@ -0,0 +1,4 @@
+# See nixos/doc/manual/development/releases.xml, subsection "After the final release time"
+{
+  state = "supported";
+}
diff --git a/nixos/doc/manual/development/releases.xml b/nixos/doc/manual/development/releases.xml
index 01c3dbc22f16..d143c2481d38 100755
--- a/nixos/doc/manual/development/releases.xml
+++ b/nixos/doc/manual/development/releases.xml
@@ -188,6 +188,23 @@
       </listitem>
     </itemizedlist>
   </section>
+  <section xml:id="after-final-release-time">
+    <title>After the final release time</title>
+    <itemizedlist spacing="compact">
+      <listitem>
+        <para>
+          Mark the old stable as <literal>deprecated</literal> or <literal>unsupported</literal> by updating
+          the <literal>state</literal> field in the <literal>.version-state.nix</literal> file to
+          the desired state. It's recommended to also add a <literal>description</literal> field in that file
+          to give the user instructions on how to actually upgrade.
+        </para>
+        <para>
+          Whether or not the old stable should be marked deprecated or unsupported depends on
+          which commitments the security team is willing to make.
+        </para>
+      </listitem>
+    </itemizedlist>
+  </section>
 </section>
 
 <section xml:id="release-schedule">
diff --git a/nixos/modules/misc/version.nix b/nixos/modules/misc/version.nix
index 315c33a462c6..6b7e8ad2f5f5 100644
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
+  nixosState      = import "${toString pkgs.path}/.version-state.nix";
+  revisionFile    = "${toString pkgs.path}/.git-revision";
+  gitRepo         = "${toString pkgs.path}/.git";
+  gitCommitId     = lib.substring 0 7 (commitIdFromGitRepo gitRepo);
 in
 
 {
@@ -60,6 +61,35 @@ in
       description = "The NixOS version suffix (e.g. <literal>1160.f2d4ee1</literal>).";
     };
 
+    nixosState = rec {
+      isSupported = mkOption {
+        readOnly = true;
+        internal = true;
+        type = types.bool;
+        default = nixosState.state == "supported";
+        description = "Whether or not this version of NixOS is supported.";
+      };
+
+      state = mkOption {
+        readOnly = true;
+        internal = true;
+        type = types.nullOr (types.enum ["supported" "deprecated" "unsupported"]);
+        default = nixosState.state;
+        description = "Support state of this version of NixOS. Both depreciated and unsupported are considered to be unsupported.";
+        example = literalExample "supported";
+      };
+
+      description = mkOption {
+        readOnly = true;
+        internal = true;
+        type = types.nullOr types.str;
+        default = if (nixosState ? description)
+                  then nixosState.description
+                  else null;
+        description = "Additional information that will be shown to the user if the state is unsupported";
+      };
+    };
+
     nixosRevision = mkOption {
       internal = true;
       type = types.str;
@@ -86,6 +116,18 @@ in
 
   config = {
 
+    warnings =
+      if !cfg.nixosState.isSupported
+      then
+        let
+          description =
+            if cfg.nixosState.description == null
+            then ""
+            else "\n${cfg.nixosState.description}";
+        in
+          [ "NixOS version ${cfg.nixosRelease} is ${cfg.nixosState.state}.${description}" ]
+      else [] ;
+
     system = {
       # These defaults are set here rather than up there so that
       # changing them would not rebuild the manual
@@ -112,6 +154,8 @@ in
         HOME_URL="https://nixos.org/"
         SUPPORT_URL="https://nixos.org/nixos/support.html"
         BUG_REPORT_URL="https://github.com/NixOS/nixpkgs/issues"
+        IS_SUPPORTED=${toString config.system.nixosState.isSupported}
+        SUPPORT_STATE="${toString config.system.nixosState.state}"
       '';
 
   };
