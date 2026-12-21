From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] symlinkJoin: Use proper quoting so structuredAttrs can have paths with whitespace
Date: Mon, 21 Dec 2026 20:38:25 +0000
Message-ID: <605700.patch.2cf954384b01@nixpkgs.nixlore.dev>
In-Reply-To: <605700@nixpkgs.nixlore.dev>
References: <605700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605700/commits/2cf954384b01ec8140352c25524297c1f85fd705
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../trivial-builders/default.nix              |  6 ++---
 .../trivial-builders/test/symlink-join.nix    | 24 +++++++++++++++++++
 2 files changed, 27 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index dcd69ab5f1dc..00e3705de886 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -619,9 +619,9 @@ rec {
             mapfile -d " " -t paths < "$pathsPath"
           fi
           for i in "''${paths[@]}"; do
-            ${optionalString (!failOnMissing) "if test -d $i; then "}${lndir}/bin/lndir -silent $i $out${
-              optionalString (!failOnMissing) "; fi"
-            }
+            ${
+              optionalString (!failOnMissing) ''if test -d "$i"; then ''
+            }${lndir}/bin/lndir -silent "$i" $out${optionalString (!failOnMissing) "; fi"}
           done
           ${postBuild}
         '';
diff --git a/pkgs/build-support/trivial-builders/test/symlink-join.nix b/pkgs/build-support/trivial-builders/test/symlink-join.nix
index 30556add3119..00e62a7a83f8 100644
--- a/pkgs/build-support/trivial-builders/test/symlink-join.nix
+++ b/pkgs/build-support/trivial-builders/test/symlink-join.nix
@@ -31,6 +31,12 @@ let
     text = "qux";
   };
 
+  buzz = writeTextFile {
+    name = "buzz";
+    text = "buzz";
+    destination = "/te st/etc/test.d/buzz";
+  };
+
   emulatedSymlinkJoinFooBarStrip = runCommandLocal "symlinkJoin-strip-foo-bar" { } ''
     mkdir $out
     ln -s ${foo}/etc/test.d/foo $out/
@@ -114,6 +120,24 @@ in
     expected = emulatedSymlinkJoinFooBarStrip;
   };
 
+  symlinkJoin-with-spaces = testEqualContents {
+    assertion = "symlinkJoin-with-spaces";
+    actual = symlinkJoin {
+      name = "symlinkJoinSpaces";
+      __structuredAttrs = true;
+      paths = [
+        foo
+        "${buzz}/te st"
+      ];
+      stripPrefix = "/etc/test.d/";
+    };
+    expected = runCommandLocal "symlinkJoin-expect-space" { } ''
+      mkdir "$out"
+      ln -s "${foo}/etc/test.d/foo" $out/
+      ln -s "${buzz}/te st/etc/test.d/buzz" $out/
+    '';
+  };
+
   symlinkJoin-fails-on-missing =
     runCommandLocal "symlinkJoin-fails-on-missing"
       {
