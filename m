From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] alive2: 22.0 -> 23.0
Date: Mon, 28 Dec 2026 01:43:16 +0000
Message-ID: <608292.patch.56958b6cc783@nixpkgs.nixlore.dev>
In-Reply-To: <608292@nixpkgs.nixlore.dev>
References: <608292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608292/commits/56958b6cc783b4764b5cbe03c68298b621cb3df5
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini 4 Hydrogen High)
Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/al/alive2/package.nix          | 23 ++++++++----
 pkgs/by-name/al/alive2/support-nofree.patch | 40 +++++++++++++++++++++
 2 files changed, 56 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/by-name/al/alive2/support-nofree.patch

diff --git a/pkgs/by-name/al/alive2/package.nix b/pkgs/by-name/al/alive2/package.nix
index fa2f39cde72a..5a932db89f56 100644
--- a/pkgs/by-name/al/alive2/package.nix
+++ b/pkgs/by-name/al/alive2/package.nix
@@ -1,7 +1,8 @@
 {
   lib,
-  llvmPackages_22,
+  llvmPackages,
   fetchFromGitHub,
+  fetchpatch,
   re2c,
   z3,
   hiredis,
@@ -11,13 +12,9 @@
   python3,
   nix-update-script,
 }:
-let
-  # pin to llvm_22 as alive2 v22 targets LLVM 22
-  llvmPackages = llvmPackages_22;
-in
 llvmPackages.stdenv.mkDerivation (finalAttrs: {
   pname = "alive2";
-  version = "22.0";
+  version = "23.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -26,9 +23,21 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
     owner = "AliveToolkit";
     repo = "alive2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VCI3eO+JrFokSj+Jxohl4CkTyDkzcF5jV2fNaoSsmhg=";
+    hash = "sha256-Aaktd78j9lwcme8HS6+Ex1vL9++V71q2vt1hYMVMsCI=";
   };
 
+  patches = [
+    # Fix value conversion of null splat vectors on LLVM 23
+    (fetchpatch {
+      url = "https://github.com/AliveToolkit/alive2/commit/c5619c8a99b3cb9d4adb656e067297ecd8afd3f4.patch";
+      hash = "sha256-SslwA3PF+FkmroupJMI/gaUqchHOXb6o0TQszav+7WY=";
+    })
+    # Support LLVM Attribute::NoFree for LLVM 23 tests. Kept as a local patch
+    # instead of fetchpatch because upstream's commit (168974ae) also adds
+    # Attribute::NoFreeObj, which does not exist until LLVM 24.
+    ./support-nofree.patch
+  ];
+
   nativeBuildInputs = [
     cmake
     ninja
diff --git a/pkgs/by-name/al/alive2/support-nofree.patch b/pkgs/by-name/al/alive2/support-nofree.patch
new file mode 100644
index 000000000000..fff9d52f202a
--- /dev/null
+++ b/pkgs/by-name/al/alive2/support-nofree.patch
@@ -0,0 +1,40 @@
+diff --git a/ir/attrs.cpp b/ir/attrs.cpp
+index 92d26456e..7735ea27c 100644
+--- a/ir/attrs.cpp
++++ b/ir/attrs.cpp
+@@ -63,6 +63,8 @@ ostream& operator<<(ostream &os, const ParamAttrs &attr) {
+   }
+   if (attr.has(ParamAttrs::Writable))
+     os << "writable ";
++  if (attr.has(ParamAttrs::NoFree))
++    os << "nofree ";
+   if (!attr.initializes.empty()) {
+     os << "initializes(";
+     bool first = true;
+diff --git a/ir/attrs.h b/ir/attrs.h
+index 9ba88e959..a992cfcb1 100644
+--- a/ir/attrs.h
++++ b/ir/attrs.h
+@@ -71,6 +71,7 @@ class ParamAttrs final {
+                    ZeroExt = 1<<13, SignExt = 1<<14, InReg = 1<<15,
+                    NoFPClass = 1<<16, DeadOnUnwind = 1<<17,
+                    Writable = 1<<18, DeadOnReturn = 1<<19,
++                   NoFree = 1<<20,
+                    IsArg = 1<<31 // used internally to make values as arguments
+                   };
+ 
+diff --git a/llvm_util/llvm2alive.cpp b/llvm_util/llvm2alive.cpp
+index cdec19fca..8aa75aa82 100644
+--- a/llvm_util/llvm2alive.cpp
++++ b/llvm_util/llvm2alive.cpp
+@@ -1696,6 +1696,10 @@ class llvm2alive_ : public llvm::InstVisitor<llvm2alive_, unique_ptr<Instr>> {
+         ranges::sort(attrs.initializes);
+         break;
+ 
++      case llvm::Attribute::NoFree:
++        attrs.set(ParamAttrs::NoFree);
++        break;
++
+       default:
+         // If it is call site, it should be added at approximation list
+         if (!is_callsite)
