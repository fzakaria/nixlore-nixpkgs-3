From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib: deprecation, renameWarning, release constants
Date: Thu, 06 Oct 2016 23:46:13 +0000
Message-ID: <19315.patch.6204160a2a34@nixpkgs.nixlore.dev>
In-Reply-To: <19315@nixpkgs.nixlore.dev>
References: <19315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19315/commits/6204160a2a34262f8195e7db671116f126b5d68b
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduce the concept of attribute deprecation.
A new library contains deprecation functions (for now only
`renamedWarning`) that annotate functions and print a deprecation
warning.

In order to manage time until a symbol is removed, we introduce release
constants that are used in the warning messages and contain release
names and dates.

As an example, `opusTools` is renamed to `opus-tools`, with the
reasoning that the related `vorbis-tools` uses a different naming
scheme. Users on master will immediately get a warning, users of stable
channels can find out about the changed attribute from the changelog
when they update to a new release.
---
 lib/default.nix                 |  6 ++++--
 lib/deprecate.nix               | 19 +++++++++++++++++++
 lib/releases.nix                | 22 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  8 +++++++-
 4 files changed, 52 insertions(+), 3 deletions(-)
 create mode 100644 lib/deprecate.nix
 create mode 100644 lib/releases.nix

diff --git a/lib/default.nix b/lib/default.nix
index cb9a9b0bd4d0..547abce9dc0e 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -24,10 +24,12 @@ let
   licenses = import ./licenses.nix;
   platforms = import ./platforms.nix;
   systems = import ./systems.nix;
+  releases = import ./releases.nix;
 
   # misc
   debug = import ./debug.nix;
   misc = import ./deprecated.nix;
+  deprecate = import ./deprecate.nix;
 
   # domain-specific
   sandbox = import ./sandbox.nix;
@@ -38,8 +40,8 @@ in
             attrsets lists strings stringsWithDeps
             customisation maintainers meta sources
             modules options types
-            licenses platforms systems
-            debug misc
+            licenses platforms systems releases
+            debug misc deprecate
             sandbox fetchers;
   }
   # !!! don't include everything at top-level; perhaps only the most
diff --git a/lib/deprecate.nix b/lib/deprecate.nix
new file mode 100644
index 000000000000..37b4244e4c8c
--- /dev/null
+++ b/lib/deprecate.nix
@@ -0,0 +1,19 @@
+# deprecation functions
+
+let
+  releases = import ./releases.nix;
+  trivial  = import ./trivial.nix;
+
+in
+{
+    warnRenamed = {
+      oldName
+    , newName
+    , reason
+    , removedAt ? releases.next
+    }: trivial.warn ''
+      "${oldName}" has been renamed to "${newName}".
+      It will be removed in ${releases.asString removedAt}.
+      Reason: ${reason}
+    '';
+}
diff --git a/lib/releases.nix b/lib/releases.nix
new file mode 100644
index 000000000000..c7f9334007b0
--- /dev/null
+++ b/lib/releases.nix
@@ -0,0 +1,22 @@
+# nixpkgs/nixos release information
+rec {
+
+  # formatting releases
+  asString = {
+    name
+  , releaseDate
+  }: "${name} (release date ${releaseDate})";
+
+  next = nixos-17-first;
+
+  nixos-17-first = {
+    name = "NixOS 17.?";
+    releaseDate = "early 2017";
+  };
+
+  "nixos-16.09" = {
+    name = "NixOS 16.09";
+    releaseDate = "2016-10-03";
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b10ef4821284..77395fddf705 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13838,7 +13838,13 @@ in
 
   opusfile = callPackage ../applications/audio/opusfile { };
 
-  opusTools = callPackage ../applications/audio/opus-tools { };
+  opusTools = lib.deprecate.warnRenamed {
+    oldName   = "opusTools";
+    newName   = "opus-tools";
+    removedAt = lib.releases.next;
+    reason    = "Consistency with vorbis-tools";
+  } opus-tools;
+  opus-tools = callPackage ../applications/audio/opus-tools { };
 
   orpie = callPackage ../applications/misc/orpie { gsl = gsl_1; };
 
