From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/18] wokring on luajit interpreters
Date: Mon, 15 Jan 2018 15:53:17 +0000
Message-ID: <33903.patch.9a11b581612b@nixpkgs.nixlore.dev>
In-Reply-To: <33903@nixpkgs.nixlore.dev>
References: <33903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33903/commits/9a11b581612bd2a5dbb0f99cdc72f1afce02bef8
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/luajit/2.0.nix     |  9 +++++++++
 pkgs/development/interpreters/luajit/2.1.nix     |  6 ++++++
 pkgs/development/interpreters/luajit/default.nix |  1 -
 pkgs/top-level/all-packages.nix                  | 10 ++--------
 4 files changed, 17 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/development/interpreters/luajit/2.0.nix
 create mode 100644 pkgs/development/interpreters/luajit/2.1.nix

diff --git a/pkgs/development/interpreters/luajit/2.0.nix b/pkgs/development/interpreters/luajit/2.0.nix
new file mode 100644
index 000000000000..eb17701dd6a8
--- /dev/null
+++ b/pkgs/development/interpreters/luajit/2.0.nix
@@ -0,0 +1,9 @@
+{ self, callPackage, lib }:
+callPackage ./default.nix {
+    version = "2.0.5";
+    isStable = true;
+    sha256 = "0yg9q4q6v028bgh85317ykc9whgxgysp76qzaqgq55y6jy11yjw7";
+    extraMeta = {
+      platforms = lib.filter (p: p != "aarch64-linux") lib.meta.platforms;
+    };
+}
diff --git a/pkgs/development/interpreters/luajit/2.1.nix b/pkgs/development/interpreters/luajit/2.1.nix
new file mode 100644
index 000000000000..510ac3eab732
--- /dev/null
+++ b/pkgs/development/interpreters/luajit/2.1.nix
@@ -0,0 +1,6 @@
+{ self, callPackage, lib }:
+callPackage ./default.nix {
+  version = "2.1.0-beta3";
+  isStable = false;
+  sha256 = "1hyrhpkwjqsv54hnnx4cl8vk44h9d6c9w0fz1jfjz00w255y7lhs";
+}
diff --git a/pkgs/development/interpreters/luajit/default.nix b/pkgs/development/interpreters/luajit/default.nix
index 8dcbfc2e915c..1e7ee45af7fc 100644
--- a/pkgs/development/interpreters/luajit/default.nix
+++ b/pkgs/development/interpreters/luajit/default.nix
@@ -4,7 +4,6 @@
 , sha256
 , version
 , extraMeta ? {}
-, makeWrapper
 , lua-setup-hook
 , callPackage
 , self
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aabba90cc234..a58bc5f76cd9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7853,17 +7853,11 @@ in
   luaPackages = lua52Packages;
 
   # override instead ?
-  luajit_2_0 = callPackages ../development/interpreters/luajit {
+  luajit_2_0 = callPackage ../development/interpreters/luajit/2.0.nix {
     self = luajit_2_0;
-    version = "2.0.5";
-    isStable = true;
-    sha256 = "0yg9q4q6v028bgh85317ykc9whgxgysp76qzaqgq55y6jy11yjw7";
-    extraMeta = {
-      platforms = lib.filter (p: p != "aarch64-linux") meta.platforms;
-    };
   };
 
-  luajit_2_1 = callPackages ../development/interpreters/luajit {
+  luajit_2_1 = callPackage ../development/interpreters/luajit/2.1.nix {
     self = luajit_2_1;
     version = "2.1.0-beta3";
     isStable = false;
