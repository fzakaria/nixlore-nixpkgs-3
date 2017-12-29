From: "Orivej Desh" <orivej@gmx.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] beegfs: restrict kernel version
Date: Fri, 29 Dec 2017 01:59:02 +0000
Message-ID: <33157.patch.74b950dc4f2a@nixpkgs.nixlore.dev>
In-Reply-To: <33157@nixpkgs.nixlore.dev>
References: <33157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33157/commits/74b950dc4f2ad30eac429fb597c4e15124bdcf96
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BeeGFS 6.17 fails to build with Linux 4.14.
---
 pkgs/os-specific/linux/beegfs/kernel-module.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/linux/beegfs/kernel-module.nix b/pkgs/os-specific/linux/beegfs/kernel-module.nix
index e68a9eab3785..4525d156159b 100644
--- a/pkgs/os-specific/linux/beegfs/kernel-module.nix
+++ b/pkgs/os-specific/linux/beegfs/kernel-module.nix
@@ -16,6 +16,8 @@ in stdenv.mkDerivation {
 
   nativeBuildInputs = [ which kmod ];
 
+  buildInputs = kernel.moduleBuildDependencies;
+
   makeFlags = [ "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build/" ];
 
   postPatch = ''
@@ -39,5 +41,6 @@ in stdenv.mkDerivation {
     platforms = [ "i686-linux" "x86_64-linux" ];
     license = licenses.gpl2;
     maintainers = with maintainers; [ markuskowa ];
+    broken = versionAtLeast kernel.version "4.14";
   };
 }
