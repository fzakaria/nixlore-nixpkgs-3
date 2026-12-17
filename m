From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] go_1_28: init at 1.28rc1
Date: Thu, 17 Dec 2026 17:57:05 +0000
Message-ID: <603867.patch.6f574fd73ce5@nixpkgs.nixlore.dev>
In-Reply-To: <603867@nixpkgs.nixlore.dev>
References: <603867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603867/commits/6f574fd73ce539fd668253653ac36d0e5d2317fe
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/go/1.28.nix | 44 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  5 +++
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/compilers/go/1.28.nix

diff --git a/pkgs/development/compilers/go/1.28.nix b/pkgs/development/compilers/go/1.28.nix
new file mode 100644
index 000000000000..68dc1a8fd02c
--- /dev/null
+++ b/pkgs/development/compilers/go/1.28.nix
@@ -0,0 +1,44 @@
+{
+  buildGo128Module,
+  callPackage,
+  fetchurl,
+  buildPackages,
+}:
+
+let
+  mkGoDerivation = callPackage ./generic.nix { };
+in
+mkGoDerivation (finalAttrs: {
+  version = "1.28rc1";
+  src = fetchurl {
+    url = "https://go.dev/dl/go${finalAttrs.version}.src.tar.gz";
+    hash = "sha256-WjA0uqkrYviRZcYglKNGNDQ4v1fraTjvYHZ4Ndot3cI=";
+  };
+  patches = [
+    # This patch is never used in tree, and very rarely out-of-tree. The one exception is in
+    # gomod2nix. ref. https://github.com/NixOS/nixpkgs/pull/109127 (patchfile in PR has more context)
+    ./go_no_vendor_checks-1.27.patch
+  ];
+  buildGoModule = buildGo128Module;
+  internalPIESupport = {
+    android = [ "arm64" ];
+    darwin = [
+      "amd64"
+      "arm64"
+    ];
+    linux = [
+      "amd64"
+      "arm64"
+      "loong64"
+      "ppc64"
+      "ppc64le"
+      "s390x"
+    ];
+    windows = [
+      "386"
+      "amd64"
+      "arm64"
+    ];
+  };
+  bootstrap = buildPackages.callPackage ./1.26.nix { };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a1794d8a4803..733817877d1f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6223,6 +6223,11 @@ with pkgs;
     go = buildPackages.go_1_27;
   };
 
+  go_1_28 = callPackage ../development/compilers/go/1.28.nix { };
+  buildGo128Module = callPackage ../build-support/go/module.nix {
+    go = buildPackages.go_1_28;
+  };
+
   ### DEVELOPMENT / HARE
 
   hareHook = callPackage ../by-name/ha/hare/hook.nix { };
