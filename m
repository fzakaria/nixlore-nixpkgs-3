From: =?utf-8?b?Q2hyaXN0aWFuIEvDtmdsZXIgKGNocmlzLWFnZW50KQ==?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linuxPackages.tbs: extract kernel.signAndCompressModules
Date: Fri, 11 Dec 2026 17:35:42 +0000
Message-ID: <600927.patch.40ac0eb4eb2c@nixpkgs.nixlore.dev>
In-Reply-To: <600927@nixpkgs.nixlore.dev>
References: <600927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600927/commits/40ac0eb4eb2cf05107e500203ce4e9e8e4767a00
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/build.nix |  9 +++++++++
 pkgs/os-specific/linux/tbs/default.nix  | 11 +----------
 2 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/build.nix b/pkgs/os-specific/linux/kernel/build.nix
index 03b32b17ba74..0826f9cefd3c 100644
--- a/pkgs/os-specific/linux/kernel/build.nix
+++ b/pkgs/os-specific/linux/kernel/build.nix
@@ -585,6 +585,15 @@ lib.makeOverridable (
       kernelOlder = lib.versionOlder baseVersion;
       kernelAtLeast = lib.versionAtLeast baseVersion;
       inherit installTargetFor;
+
+      # For modules installed manually, bypassing Kbuild's modules_install.
+      signAndCompressModules = dir: ''
+        find "${dir}" -type f -name '*.ko' -print0 |
+          while IFS= read -r -d "" module; do
+            ${lib.getExe buildPackages.kmodigest} "$module"
+            xz "$module"
+          done
+      '';
     };
 
     installTargets = [
diff --git a/pkgs/os-specific/linux/tbs/default.nix b/pkgs/os-specific/linux/tbs/default.nix
index fd97b15b2505..d9056b9ece75 100644
--- a/pkgs/os-specific/linux/tbs/default.nix
+++ b/pkgs/os-specific/linux/tbs/default.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   kernel,
   kmod,
-  kmodigest,
   patchutils,
   perlPackages,
 }:
@@ -68,19 +67,11 @@ stdenv.mkDerivation {
   nativeBuildInputs = [
     patchutils
     kmod
-    kmodigest
     perlPackages.ProcProcessTable
   ]
   ++ kernel.moduleBuildDependencies;
 
-  postInstall = ''
-    # media_build installs the modules itself, bypassing kbuild's signing rule.
-    find "$out/lib/modules/${kernel.modDirVersion}" -type f -name '*.ko' -print0 |
-      while IFS= read -r -d "" module; do
-        kmodigest "$module"
-        xz "$module"
-      done
-  '';
+  postInstall = kernel.signAndCompressModules "$out/lib/modules/${kernel.modDirVersion}";
 
   meta = {
     homepage = "https://www.tbsdtv.com/";
