From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.exinst-base: fix test macro expansion on Darwin
Date: Sun, 20 Dec 2026 07:58:42 +0000
Message-ID: <604971.patch.81a3a3fc61f8@nixpkgs.nixlore.dev>
In-Reply-To: <604971@nixpkgs.nixlore.dev>
References: <604971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604971/commits/81a3a3fc61f837118cb5f54545890ebdd72666ce
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-darwin.nix  |  5 ++
 .../patches/exinst-base-clang-cpp.patch       | 66 +++++++++++++++++++
 2 files changed, 71 insertions(+)
 create mode 100644 pkgs/development/haskell-modules/patches/exinst-base-clang-cpp.patch

diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
index 44a0baff0e67..44e6ccfc663a 100644
--- a/pkgs/development/haskell-modules/configuration-darwin.nix
+++ b/pkgs/development/haskell-modules/configuration-darwin.nix
@@ -24,6 +24,11 @@ self: super:
 
     double-conversion = addExtraLibrary pkgs.libcxx super.double-conversion;
 
+    # Clang's traditional CPP does not substitute macro parameters inside
+    # apostrophe-delimited promoted Haskell constructors. Expand the test
+    # instances explicitly without dropping any of the Hashable checks.
+    exinst-base = appendPatch ./patches/exinst-base-clang-cpp.patch super.exinst-base;
+
     # darwin doesn't have sub-second resolution
     # https://github.com/hspec/mockery/issues/11
     mockery = overrideCabal (drv: {
diff --git a/pkgs/development/haskell-modules/patches/exinst-base-clang-cpp.patch b/pkgs/development/haskell-modules/patches/exinst-base-clang-cpp.patch
new file mode 100644
index 000000000000..f44dc9e40d2a
--- /dev/null
+++ b/pkgs/development/haskell-modules/patches/exinst-base-clang-cpp.patch
@@ -0,0 +1,66 @@
+--- a/tests/Main.hs
++++ b/tests/Main.hs
+@@ -77,31 +76,0 @@
+-#define INSTANCETRON(c) \
+-  instance c (X1 'False); \
+-  instance c (X1 'True); \
+-  instance c (X2 'False 'False); \
+-  instance c (X2 'False 'True); \
+-  instance c (X2 'True 'False); \
+-  instance c (X2 'True 'True); \
+-  instance c (X3 'False 'False 'False); \
+-  instance c (X3 'False 'False 'True); \
+-  instance c (X3 'False 'True 'False); \
+-  instance c (X3 'False 'True 'True); \
+-  instance c (X3 'True 'False 'False); \
+-  instance c (X3 'True 'False 'True); \
+-  instance c (X3 'True 'True 'False); \
+-  instance c (X3 'True 'True 'True); \
+-  instance c (X4 'False 'False 'False 'False); \
+-  instance c (X4 'False 'False 'False 'True); \
+-  instance c (X4 'False 'False 'True 'False); \
+-  instance c (X4 'False 'False 'True 'True); \
+-  instance c (X4 'False 'True 'False 'False); \
+-  instance c (X4 'False 'True 'False 'True); \
+-  instance c (X4 'False 'True 'True 'False); \
+-  instance c (X4 'False 'True 'True 'True); \
+-  instance c (X4 'True 'False 'False 'False); \
+-  instance c (X4 'True 'False 'False 'True); \
+-  instance c (X4 'True 'False 'True 'False); \
+-  instance c (X4 'True 'False 'True 'True); \
+-  instance c (X4 'True 'True 'False 'False); \
+-  instance c (X4 'True 'True 'False 'True); \
+-  instance c (X4 'True 'True 'True 'False); \
+-  instance c (X4 'True 'True 'True 'True)
+@@ -225 +194,30 @@
+-INSTANCETRON(Hashable)
++instance Hashable (X1 'False);
++instance Hashable (X1 'True);
++instance Hashable (X2 'False 'False);
++instance Hashable (X2 'False 'True);
++instance Hashable (X2 'True 'False);
++instance Hashable (X2 'True 'True);
++instance Hashable (X3 'False 'False 'False);
++instance Hashable (X3 'False 'False 'True);
++instance Hashable (X3 'False 'True 'False);
++instance Hashable (X3 'False 'True 'True);
++instance Hashable (X3 'True 'False 'False);
++instance Hashable (X3 'True 'False 'True);
++instance Hashable (X3 'True 'True 'False);
++instance Hashable (X3 'True 'True 'True);
++instance Hashable (X4 'False 'False 'False 'False);
++instance Hashable (X4 'False 'False 'False 'True);
++instance Hashable (X4 'False 'False 'True 'False);
++instance Hashable (X4 'False 'False 'True 'True);
++instance Hashable (X4 'False 'True 'False 'False);
++instance Hashable (X4 'False 'True 'False 'True);
++instance Hashable (X4 'False 'True 'True 'False);
++instance Hashable (X4 'False 'True 'True 'True);
++instance Hashable (X4 'True 'False 'False 'False);
++instance Hashable (X4 'True 'False 'False 'True);
++instance Hashable (X4 'True 'False 'True 'False);
++instance Hashable (X4 'True 'False 'True 'True);
++instance Hashable (X4 'True 'True 'False 'False);
++instance Hashable (X4 'True 'True 'False 'True);
++instance Hashable (X4 'True 'True 'True 'False);
++instance Hashable (X4 'True 'True 'True 'True)
