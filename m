From: "Aycan iRiCAN" <iricanaycan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages: introduced ShellCheck.
Date: Wed, 17 Sep 2014 09:03:16 +0000
Message-ID: <4126.patch.cef02482c646@nixpkgs.nixlore.dev>
In-Reply-To: <4126@nixpkgs.nixlore.dev>
References: <4126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4126/commits/cef02482c646edf726fc38fd901ec366f3b52ae9
X-GitHub-Login: aycanirican
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/haskell/ShellCheck/default.nix   | 18 ++++++++++++++++++
 pkgs/top-level/haskell-packages.nix            |  1 +
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/development/libraries/haskell/ShellCheck/default.nix

diff --git a/pkgs/development/libraries/haskell/ShellCheck/default.nix b/pkgs/development/libraries/haskell/ShellCheck/default.nix
new file mode 100644
index 000000000000..7f15fa6b30c4
--- /dev/null
+++ b/pkgs/development/libraries/haskell/ShellCheck/default.nix
@@ -0,0 +1,18 @@
+{ cabal, json, mtl, parsec, QuickCheck, regexCompat }:
+
+cabal.mkDerivation (self: {
+  pname = "ShellCheck";
+  version = "0.3.4";
+  sha256 = "07fw8c33p7h1kvg899dwnvqpxpywcidhbw9jhjd8xsma7kz471iw";
+  isLibrary = true;
+  isExecutable = true;
+  buildDepends = [ json mtl parsec QuickCheck regexCompat ];
+  testDepends = [ json mtl parsec QuickCheck regexCompat ];
+  meta = {
+    homepage = "http://www.shellcheck.net/";
+    description = "Shell script analysis tool";
+    license = "unknown";
+    platforms = self.ghc.meta.platforms;
+  };
+})
+
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 02b38c5f86fc..b1c78ba59937 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -2207,6 +2207,7 @@ self : let callPackage = x : y : modifyPrio (newScope self x y); in
 
   setlocale = callPackage ../development/libraries/haskell/setlocale {};
 
+  shellCheck = callPackage ../development/libraries/haskell/ShellCheck {};
 
   shellish = callPackage ../development/libraries/haskell/shellish {};
 
