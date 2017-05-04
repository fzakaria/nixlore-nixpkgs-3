From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Python: check if multiple versions of a package in a closure
Date: Thu, 04 May 2017 19:28:57 +0000
Message-ID: <25506.patch.d67f5011ac29@nixpkgs.nixlore.dev>
In-Reply-To: <25506@nixpkgs.nixlore.dev>
References: <25506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25506/commits/d67f5011ac29b1379921dc2d760a6232bcbd18f8
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While we try to prevent having multiple versions of Python packages it
still sometimes happens we need them. It also occasionally happens that
we end up with multiple versions of the same package in one closure, and
that is something Python cannot handle.

Currently we check for this after building the package. In most cases we
might be able to catch this already during evaluation time, by asserting
we do not have any duplicate name parts of Python derivations.
---
 pkgs/top-level/python-packages.nix | 38 ++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d60d27070707..892a5274a0b4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -70,6 +70,41 @@ let
   # This should become part of stdenv!
   sharedLibraryExtension = if stdenv.isDarwin then ".dylib" else ".so";
 
+  # Get name part of derivation.
+  getName = drvName: (builtins.parseDrvName drvName).name;
+
+
+  # Check if different versions of the same package exist.
+  assertUniquePythonPackages = drvs: let
+    pkgs = builtins.filter (x: builtins.hasAttr "python" x) (closePropagation drvs);
+    names = map (x: getAttr "name" x) pkgs;
+  in assertUniqueNames names;
+
+
+  # Check if different versions of the same package exist.
+  # `list` is a list of strings with names consisting of name and version part.
+  assertUniqueNames = names: let
+    uniqueNames = unique names;
+    pred = x:  let
+      name = getName x;
+      version = getVersion x;
+      check = y: if (name != (getName y)) then true else throw "Duplicates ${x} and ${y}";
+    in all check (remove x uniqueNames);
+  in all pred uniqueNames;
+
+#   # Determine frequencies of items in list.
+#   frequencies = list:
+#     unique = lib.unique list;
+#     counts = map (y: count (x: x==y) list) unique;
+#   in builtins.listToAttrs (zipListsWith (a: b) {name = a; value = b;}  unique counts);
+#
+#   duplicates = drvs: pname: let
+#     pkgs = builtins.filter (x: builtins.hasAttr python x) (lib.closePropagation drvs);
+#     names = builtins.map lib.getName pkgs + pname;
+#   in
+
+
+
 in {
 
   inherit python bootstrapped-pip pythonAtLeast pythonOlder isPy26 isPy27 isPy33 isPy34 isPy35 isPy36 isPyPy isPy3k mkPythonDerivation buildPythonPackage buildPythonApplication;
@@ -88,6 +123,9 @@ in {
 
   vowpalwabbit = callPackage ../development/python-modules/vowpalwabbit { pythonPackages = self; };
 
+#   unique = assertUniqueNames [ self.django_1_6.name self.django_1_8.name self.numpy.name ];
+  unique = assertUniquePythonPackages [ self.django_1_6 self.django_1_8 self.numpy ];
+
   acoustics = buildPythonPackage rec {
     pname = "acoustics";
     version = "0.1.2";
