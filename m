From: "Sibi" <sibi@psibi.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] new package: hatt
Date: Thu, 26 Feb 2015 10:05:36 +0000
Message-ID: <6569.patch.db55edbeff75@nixpkgs.nixlore.dev>
In-Reply-To: <6569@nixpkgs.nixlore.dev>
References: <6569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6569/commits/db55edbeff7567b224a0ac93eb60f8b099f335b2
X-GitHub-Login: psibi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/haskell/hatt/default.nix         | 18 ++++++++++++++++++
 pkgs/top-level/haskell-packages.nix            |  2 ++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/development/libraries/haskell/hatt/default.nix

diff --git a/pkgs/development/libraries/haskell/hatt/default.nix b/pkgs/development/libraries/haskell/hatt/default.nix
new file mode 100644
index 000000000000..313188ec5e36
--- /dev/null
+++ b/pkgs/development/libraries/haskell/hatt/default.nix
@@ -0,0 +1,18 @@
+{ cabal, ansiWlPprint, cmdargs, haskeline, parsec, QuickCheck,
+  testFramework, testFrameworkQuickcheck2
+}:
+
+cabal.mkDerivation (self: {
+  pname = "hatt";
+  version = "1.5.0.3";
+  sha256 = "0dgjia07v489wlk23hg84d1043rh71hl9yg7vdcih2jcj8pn00z4";
+  buildDepends = [
+    ansiWlPprint cmdargs haskeline parsec 
+  ];
+  testDepends = [ QuickCheck testFramework testFrameworkQuickcheck2 ];
+  meta = {
+    homepage = "http://extralogical.net/projects/hatt";
+    description = "classical propositional logic library";
+    license = self.stdenv.lib.licenses.bsd3;
+  };
+})
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index c17972dbd388..c397bac1e220 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -1166,6 +1166,8 @@ self : let callPackage = x : y : modifyPrio (newScope self x y); in
 
   hastePerch = callPackage ../development/libraries/haskell/haste-perch {};
 
+  hatt = callPackage ../development/libraries/haskell/hatt {};
+
   HaTeX = callPackage ../development/libraries/haskell/HaTeX {};
 
   hcltest = callPackage ../development/libraries/haskell/hcltest {};
