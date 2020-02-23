From: "tilpner" <till@hoeppner.ws>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/version: obfuscate stateVersion to discourage modification
Date: Sun, 23 Feb 2020 18:35:50 +0000
Message-ID: <80907.patch.e3c6961bf548@nixpkgs.nixlore.dev>
In-Reply-To: <80907@nixpkgs.nixlore.dev>
References: <80907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80907/commits/e3c6961bf5487c1953a549262843a771438abfc0
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many users get the impression of having to update stateVersion when
upgrading their channel, and cause subtle or obvious breakage.

This happened repeatedly, despite nixos-generate-config adding
5 lines of comment around the definition.

Because the value of stateVersion is a NixOS version, e.g. "19.09",
people were tricked into believing this option sets the state ("system
version") of their system, when instead it sets the system version
of the state to stay compatible with.

This commit changes nothing about stateVersion itself, to ensure
backwards compatibility with uses of stateVersion inside and outside
of nixpkgs.

Instead, it now sets stateVersion to an expression that doesn't look
like a NixOS version, and should not invoke the notion of needing to be
updated.

Example configuration snippet:
system.stateVersion = lib.nixos.decodeStateVersion 2989;

Some effort is made to prevent decoding to invalid versions, but
those can still be set.

This is only for newly generated configurations, and the obfuscation
can be bypassed by just setting stateVersion to e.g. "20.03" directly,
without encoding/decoding.
---
 lib/default.nix                         |  2 ++
 lib/nixos.nix                           | 27 +++++++++++++++++++++++++
 nixos/modules/installer/tools/tools.nix |  4 ++--
 nixos/modules/misc/version.nix          |  4 ++++
 4 files changed, 35 insertions(+), 2 deletions(-)
 create mode 100644 lib/nixos.nix

diff --git a/lib/default.nix b/lib/default.nix
index d2fe018aa6af..000a1cb24151 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -55,6 +55,8 @@ let
     # back-compat aliases
     platforms = systems.doubles;
 
+    nixos = callLibs ./nixos.nix;
+
     inherit (builtins) add addErrorContext attrNames concatLists
       deepSeq elem elemAt filter genericClosure genList getAttr
       hasAttr head isAttrs isBool isInt isList isString length
diff --git a/lib/nixos.nix b/lib/nixos.nix
new file mode 100644
index 000000000000..863492d74441
--- /dev/null
+++ b/lib/nixos.nix
@@ -0,0 +1,27 @@
+/* Collection of functions and constants specific to NixOS */
+{ lib }:
+let
+  inherit (lib) versions strings;
+in rec {
+  # arbitrarily chosen, needs to be >99
+  # needs to be != 100, that would defeat the point
+  stateVersionBase = 149;
+
+  encodeStateVersion = v:
+    let parts = versions.splitVersion v;
+        numbers = map strings.toInt parts;
+     in lib.foldl' (acc: digit: acc * stateVersionBase + digit) 0 numbers;
+
+  decodeStateVersion = v:
+    let parts = n: if n == 0 then [] else [ (lib.mod n stateVersionBase) ] ++ parts (n / stateVersionBase);
+        numbers = lib.reverseList (parts v);
+        version = lib.concatMapStringsSep "." (strings.fixedWidthNumber 2) numbers;
+    in version;
+
+  sanityCheckStateVersion = newestPossibleVersion: version:
+    let minor = versions.minor version;
+        validMinorVersions = [ "03" "09" ];
+        validMinor = lib.elem minor validMinorVersions;
+        notNewerThanNixpkgs = lib.versionAtLeast newestPossibleVersion version;
+    in validMinor && notNewerThanNixpkgs;
+}
diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
index 833865e99bb3..1e718678b4c1 100644
--- a/nixos/modules/installer/tools/tools.nix
+++ b/nixos/modules/installer/tools/tools.nix
@@ -90,7 +90,7 @@ in
       # your system.  Help is available in the configuration.nix(5) man page
       # and in the NixOS manual (accessible by running ‘nixos-help’).
 
-      { config, pkgs, ... }:
+      { config, pkgs, lib, ... }:
 
       {
         imports =
@@ -174,7 +174,7 @@ in
         # this value at the release version of the first install of this system.
         # Before changing this value read the documentation for this option
         # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
-        system.stateVersion = "${config.system.nixos.release}"; # Did you read the comment?
+        system.stateVersion = lib.nixos.decodeStateVersion ${toString (lib.nixos.encodeStateVersion config.system.nixos.release)}; # Did you read the comment?
 
       }
     '';
diff --git a/nixos/modules/misc/version.nix b/nixos/modules/misc/version.nix
index 9557def622d8..c2c6b0507c53 100644
--- a/nixos/modules/misc/version.nix
+++ b/nixos/modules/misc/version.nix
@@ -89,6 +89,10 @@ in
   };
 
   config = {
+    assertions = [ {
+      assertion = lib.nixos.sanityCheckStateVersion cfg.release config.system.stateVersion;
+      message = "system.stateVersion was set to an invalid version.";
+    } ];
 
     system.nixos = {
       # These defaults are set here rather than up there so that
