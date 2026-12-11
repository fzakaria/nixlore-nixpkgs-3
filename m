From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linuxPackages.tbs: sign modules before compression
Date: Fri, 11 Dec 2026 17:35:41 +0000
Message-ID: <600927.patch.cf5059fb8bb0@nixpkgs.nixlore.dev>
In-Reply-To: <600927@nixpkgs.nixlore.dev>
References: <600927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600927/commits/cf5059fb8bb0b1a42c50f2cf0b01ba68a4ce08a7
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211173541.SINQGsDBFK_f6B60s0VmnG-LiA0_e_PMc_5n6kMwdfg@z>

---
 pkgs/os-specific/linux/tbs/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/tbs/default.nix b/pkgs/os-specific/linux/tbs/default.nix
index 050f0a8c0d8d..fd97b15b2505 100644
--- a/pkgs/os-specific/linux/tbs/default.nix
+++ b/pkgs/os-specific/linux/tbs/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   kernel,
   kmod,
+  kmodigest,
   patchutils,
   perlPackages,
 }:
@@ -67,12 +68,18 @@ stdenv.mkDerivation {
   nativeBuildInputs = [
     patchutils
     kmod
+    kmodigest
     perlPackages.ProcProcessTable
   ]
   ++ kernel.moduleBuildDependencies;
 
   postInstall = ''
-    find $out/lib/modules/${kernel.modDirVersion} -name "*.ko" -exec xz {} \;
+    # media_build installs the modules itself, bypassing kbuild's signing rule.
+    find "$out/lib/modules/${kernel.modDirVersion}" -type f -name '*.ko' -print0 |
+      while IFS= read -r -d "" module; do
+        kmodigest "$module"
+        xz "$module"
+      done
   '';
 
   meta = {
