From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] go_1_28: init at 1.28rc1
Date: Thu, 17 Dec 2026 17:57:05 +0000
Message-ID: <603867.patch.cf29aaab2c60@nixpkgs.nixlore.dev>
In-Reply-To: <603867@nixpkgs.nixlore.dev>
References: <603867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603867/commits/cf29aaab2c60115d8dfd1ab8415bb749513ca36c
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/go/1.28.nix        | 44 +++++++++++++++++++
 .../development/compilers/go/bootstrap126.nix | 26 +++++++++++
 pkgs/top-level/all-packages.nix               |  5 +++
 3 files changed, 75 insertions(+)
 create mode 100644 pkgs/development/compilers/go/1.28.nix
 create mode 100644 pkgs/development/compilers/go/bootstrap126.nix

diff --git a/pkgs/development/compilers/go/1.28.nix b/pkgs/development/compilers/go/1.28.nix
new file mode 100644
index 000000000000..72f47e704729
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
+  bootstrap = buildPackages.callPackage ./bootstrap126.nix { };
+})
diff --git a/pkgs/development/compilers/go/bootstrap126.nix b/pkgs/development/compilers/go/bootstrap126.nix
new file mode 100644
index 000000000000..871862c0e4a8
--- /dev/null
+++ b/pkgs/development/compilers/go/bootstrap126.nix
@@ -0,0 +1,26 @@
+{ callPackage }:
+callPackage ./binary.nix {
+  version = "1.24.13";
+  hashes = {
+    # Use `print-hashes.sh ${version}` to generate the list below
+    darwin-amd64 = "2fe7122cfcb50fd1e41e804402900c9ff142bd00aa9e4ffaa0de4f0340b0b5e6";
+    darwin-arm64 = "8b4ad658d0e26c675a8ea1577dd19720e0abaa71d1b74745fb780e271889674d";
+    freebsd-386 = "590f6893f6e5dd1ff38383c462675fb43083f1243eac26517126588d1c97987a";
+    freebsd-amd64 = "4e2a73c377535e76c5ec9cb6c0f8876c702df77c71bd92572cd23e3104269403";
+    freebsd-arm = "48179a936c5a900df02cb6c0f8e397f162a47bf3bca7b6b4e7a67a5b80c85ed3";
+    freebsd-arm64 = "4ac96a50e3430cd55e6b49e3b39d8e40db345566f14154d3348c509a82b8ee8e";
+    linux-386 = "27c90290e0dd678741bf3d517e2b7b846b1e4e1239dd6e58ac26064f7e93239a";
+    linux-amd64 = "625e6b3f7170876645a980a9c5813c1bba8b3182ba2d06f002b8dcbb599b9f1f";
+    linux-arm64 = "f9d17b1a3568a74cf5ff519f43de64dd6b90460fb0fc875324b3df8aba991428";
+    linux-armv6l = "b74cda955e76d84e418ab126fb8f2c4deeecb182230e36e5e33851d316d9f5b7";
+    linux-loong64 = "c2d6af05936d8bd2800f18e2e4d8c226baf063d6db14518c9627ffa2aea0fe04";
+    linux-mips = "13979028bdcf201bce439326723dbadff8bd974e092f1723c23581d8ce70c996";
+    linux-mips64 = "e49421267a4c20338b38670c1eb9119f435e26ca5e3ffb6947c5dc55e10ae20c";
+    linux-mips64le = "63c8899251361d02e05e7567f4bb306e5039232771226db029a119c687eb383f";
+    linux-mipsle = "c14252257a33ad301020db5912532234927612d2d54bcd27730cf8c90a81056d";
+    linux-ppc64 = "ec71729a6ba8793195c06cac9e7c5f1b8e233c98f3e387440cadbfbfc595b963";
+    linux-ppc64le = "8e4067a1923b4410b7b988850276c150d35305bc771bbab49328c53723f8b304";
+    linux-riscv64 = "8894082f552e989c102fff81ad206a5ee7afcd436e31fc20dbb32cdff42f7954";
+    linux-s390x = "92421d83e1b15eb3fc18cd2028aaebaff77cf22ece79e8bd6b608d584f19f4f8";
+  };
+}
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
