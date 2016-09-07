From: "David Grayson" <davidegrayson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/16] Added test/cross_system.nix to us make sure that the crossSystem argument does not affect native derivations.
Date: Wed, 07 Sep 2016 06:24:23 +0000
Message-ID: <18386.patch.12bb77f2d271@nixpkgs.nixlore.dev>
In-Reply-To: <18386@nixpkgs.nixlore.dev>
References: <18386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18386/commits/12bb77f2d2719f3e05cf00b59c7622a06dce8363
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 test/cross_system.nix | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 test/cross_system.nix

diff --git a/test/cross_system.nix b/test/cross_system.nix
new file mode 100644
index 000000000000..593892f475ba
--- /dev/null
+++ b/test/cross_system.nix
@@ -0,0 +1,35 @@
+# This file helps us test some assertions about the treatment of the
+# crossSystem top-level argument.
+#
+# Ideally, the presence of a crossSystem argument should not affect
+# *any* native derivations.  For now, we just test a few derivations
+# that are likely to have problems.
+
+rec {
+  topLevel = import ../pkgs/top-level;
+
+  pkgs = topLevel {
+    system = builtins.currentSystem;
+    crossSystem = null;
+  };
+
+  pkgsWithCross = topLevel {
+    system = builtins.currentSystem;
+    crossSystem = {
+      config = "foosys";
+      libc = "foolibc";
+    };
+  };
+
+  sameLibiconv = pkgs.libiconv == pkgsWithCross.libiconv;
+  sameGcc6 = pkgs.gcc6 == pkgsWithCross.gcc6;
+  sameGcc5 = pkgs.gcc5 == pkgsWithCross.gcc5;
+  sameGcc49 = pkgs.gcc49 == pkgsWithCross.gcc49;
+  sameGcc48 = pkgs.gcc48 == pkgsWithCross.gcc48;
+  sameGcc45 = pkgs.gcc45 == pkgsWithCross.gcc45;
+
+  # TODO: Test that *all* GCCs are the same:
+  # sameGcc = sameGcc6 && sameGcc5 && sameGcc49 && sameGcc48 && sameGcc45;
+
+  testsPass = sameLibiconv && sameGcc5;
+}
