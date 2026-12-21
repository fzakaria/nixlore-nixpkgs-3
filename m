From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/scripts/deduplicate-for-update: init
Date: Mon, 21 Dec 2026 01:03:15 +0000
Message-ID: <605294.patch.2522a6015eea@nixpkgs.nixlore.dev>
In-Reply-To: <605294@nixpkgs.nixlore.dev>
References: <605294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605294/commits/2522a6015eeae1cfa71d9bdd3bd5e43817484cb2
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/OWNERS                                     |   2 +
 .../scripts/deduplicate-for-update.nix        | 110 ++++++++++++++++++
 2 files changed, 112 insertions(+)
 create mode 100644 maintainers/scripts/deduplicate-for-update.nix

diff --git a/ci/OWNERS b/ci/OWNERS
index 5f7ef2d88cac..00c41675b48f 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -175,6 +175,8 @@ nixos/modules/installer/tools/nix-fallback-paths.nix  @Artturin @Ericson2314 @lo
 /maintainers/scripts/update.py    @jtojnar
 ## common-updater-scripts
 /pkgs/common-updater/scripts/update-source-version    @jtojnar
+## used by r-ryantm / nixpkgs-update infra
+/maintainers/scripts/deduplicate-for-update.nix @rhendric
 
 # Android tools, libraries, and environments
 /pkgs/development/android*                    @NixOS/android
diff --git a/maintainers/scripts/deduplicate-for-update.nix b/maintainers/scripts/deduplicate-for-update.nix
new file mode 100644
index 000000000000..835a86b2d867
--- /dev/null
+++ b/maintainers/scripts/deduplicate-for-update.nix
@@ -0,0 +1,110 @@
+/*
+  Sometimes several packages share the same src, in the same position in
+  Nixpkgs, such that updating one necessarily updates the other. If one is
+  producing a list of packages to receive updates, one would not want all of
+  those packages in that list. One wants a single representative. This script
+  accepts a list of attribute paths and attempts to filter out any such
+  duplicates, leaving only representatives (including "representatives" of
+  singleton sets) and puzzles (packages that can't be confidently matched with
+  any others because the algorithm doesn't know what to do with them).
+
+  The result is an attrset from paths to packages.
+
+  The current algorithm for deduplication is as follows:
+
+  * A package with an updatesWith or src.updatesWith (if updatesWith is not
+    present) passthrough attribute is either a representative or a duplicate.
+    If the value of [src.]updatesWith is equal to the attribute path of the
+    package, it is a representative. Otherwise, it is a duplicate.
+
+    The idea is that you can tag foobar-package with `src.passthru.updatesWith
+    = "foobar-package"`, and then if foobar-package-web shares that same
+    source, it will also have updatesWith = "foobar-package", and therefore
+    foobar-package-web won't receive its own independent updates.
+
+    Setting updatesWith to the path of your package can also be used to
+    override the below heuristic, if it behaves poorly for your package.
+
+  * In the absence of any updatesWith directives, packages are grouped by
+    src.drvPath and src.meta.position. Grouping on just the value of src isn't
+    enough, because sometimes the same source appears in different places in
+    Nixpkgs. (Obviously the two packages are related in that case, but they may
+    not be expected to update with each other in general.) And deduplicating on
+    just the position of src isn't enough, because sometimes the src is
+    computed from variables, but meta.position identifies only the site where
+    src is created from the variables. (Also some fetchers are not good about
+    propagating the position of their inputs. This should be fixed.) If either
+    is unavailable, the package is a puzzle (not filtered out).
+
+    Among packages so grouped, a representative is chosen by name, and the rest
+    are duplicates. The shortest name is chosen, with alphabetic ordering as a
+    tiebreaker. (It's useful for this choice to be deterministic.) This isn't
+    perfect, but it's probably good enough for most cases, and if it's not good
+    enough for you, take control with passthru.updatesWith.
+
+  Currently, this script is not used internally to Nixpkgs; its first intended
+  consumer is the r-ryantm / nixpkgs-update infrastructure, and it's being
+  placed here so the community has more control over it. update.nix does its
+  own deduplication, with its own considerations and historical quirks. Rather
+  than blocking on negotiating out all of the differences between the two
+  algorithms, I'm committing this script as an independent implementation. It
+  would be very nice to merge the two at some point in the future, so that
+  (among other benefits) anyone wondering how to get a list of packages to
+  update doesn't have to choose between doing it the r-ryantm way or the
+  update.nix way. If this is you, reader, my apologies.
+*/
+{
+  pkgs ? import ../.. {
+    config.allowAliases = false;
+    overlays = [ ];
+  },
+  names,
+
+  # For forward compatibility, in case arguments are later added and consumers
+  # use them on older Nixpkgs.
+  ...
+}:
+let
+  inherit (pkgs) lib;
+
+  evalOrEmpty =
+    x:
+    let
+      y = builtins.tryEval x;
+    in
+    lib.optionals y.success y.value;
+
+  srcPosForName =
+    name:
+    evalOrEmpty (
+      let
+        pkg = lib.attrByPath (lib.splitString "." name) null pkgs;
+        updatesWith = pkg.updatesWith or pkg.src.updatesWith or null;
+        src = pkg.src.drvPath or null;
+        pos = pkg.src.meta.position or null;
+        value.pkg = pkg;
+        value.srcPos =
+          if pkg != null && updatesWith == null && src != null && pos != null then
+            "${builtins.unsafeDiscardStringContext src}:${pos}"
+          else
+            null;
+      in
+      builtins.seq value.srcPos (
+        lib.optional (updatesWith == null || updatesWith == name) { inherit name value; }
+      )
+    );
+
+  chooseRepresentative =
+    xs:
+    builtins.head (
+      lib.sortOn (x: [
+        (builtins.stringLength x.name)
+        x.name
+      ]) xs
+    );
+
+  hasSrcPos = builtins.partition (x: x.value.srcPos != null) (lib.concatMap srcPosForName names);
+  groups = builtins.attrValues (builtins.groupBy (x: x.value.srcPos) hasSrcPos.right);
+  deduplicated = map chooseRepresentative groups ++ hasSrcPos.wrong;
+in
+lib.genAttrs' deduplicated (x: lib.nameValuePair x.name x.value.pkg)
