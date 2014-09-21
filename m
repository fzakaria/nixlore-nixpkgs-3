From: "Ian Grant Jeffries" <ian@housejeffries.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add escoger, a terminal fuzzy selector.
Date: Sun, 21 Sep 2014 18:57:03 +0000
Message-ID: <4194.patch.f32cb8180889@nixpkgs.nixlore.dev>
In-Reply-To: <4194@nixpkgs.nixlore.dev>
References: <4194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4194/commits/f32cb818088931e807e0413db5efd52cc555592c
X-GitHub-Login: seagreen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

default.nix was generated with cabal2nix, but modified to use GitHub as
the source since escoger isn't on Hackage.
---
 pkgs/tools/misc/escoger/default.nix | 30 +++++++++++++++++++++++++++++
 pkgs/top-level/haskell-packages.nix |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/tools/misc/escoger/default.nix

diff --git a/pkgs/tools/misc/escoger/default.nix b/pkgs/tools/misc/escoger/default.nix
new file mode 100644
index 000000000000..a9b22b3f0b03
--- /dev/null
+++ b/pkgs/tools/misc/escoger/default.nix
@@ -0,0 +1,30 @@
+{ cabal, dataDefault, fetchFromGitHub, HUnit, mtl, parallel
+, QuickCheck, testFramework, testFrameworkHunit
+, testFrameworkQuickcheck2, vector, vectorAlgorithms, vty
+}:
+
+cabal.mkDerivation (self: {
+  pname = "escoger";
+  version = "0.1.0.0";
+  src = fetchFromGitHub {
+    owner = "tstat";
+    repo = "escoger";
+    rev = "b6b11c51846a9283ef4ee7c839b99ded9f6c3bc8";
+    sha256 = "0n6mvg5cm50ym20bz74b7q1afkljp0fc9pxhqk0ai82a71xxbxy3";
+  };
+  isLibrary = false;
+  isExecutable = true;
+  buildDepends = [
+    dataDefault mtl parallel vector vectorAlgorithms vty
+  ];
+  testDepends = [
+    dataDefault HUnit mtl parallel QuickCheck testFramework
+    testFrameworkHunit testFrameworkQuickcheck2 vector vectorAlgorithms
+    vty
+  ];
+  meta = {
+    description = "A multithreaded terminal fuzzy selector";
+    license = self.stdenv.lib.licenses.mit;
+    platforms = self.ghc.meta.platforms;
+  };
+})
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 372f7b1863ee..b300da76d7f6 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -3113,6 +3113,8 @@ self : let callPackage = x : y : modifyPrio (newScope self x y); in
 
   commandQq = callPackage ../development/libraries/haskell/command-qq {};
 
+  escoger = callPackage ../tools/misc/escoger { };
+
   gitAnnex = callPackage ../applications/version-management/git-and-tools/git-annex {};
 
   githubBackup = callPackage ../applications/version-management/git-and-tools/github-backup {};
