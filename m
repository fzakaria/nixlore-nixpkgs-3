From: "Jack Cummings" <jack@mudshark.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] - fix spl license, add workarounds for zfs on i686-linux
Date: Sun, 14 Oct 2012 04:28:05 +0000
Message-ID: <151.patch.15884b35bd77@nixpkgs.nixlore.dev>
In-Reply-To: <151@nixpkgs.nixlore.dev>
References: <151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151/commits/15884b35bd7702646972afbac8ed99dce2fb8199
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/spl/default.nix | 2 +-
 pkgs/os-specific/linux/zfs/default.nix | 1 +
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/spl/default.nix b/pkgs/os-specific/linux/spl/default.nix
index 63a2a8454aa0..16fe040e7be0 100644
--- a/pkgs/os-specific/linux/spl/default.nix
+++ b/pkgs/os-specific/linux/spl/default.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation {
 
     homepage = http://zfsonlinux.org/;
     platforms = stdenv.lib.platforms.linux;
-    license = stdenv.lib.licenses.cddl;
+    license = stdenv.lib.licenses.gpl2Plus;
     maintainers = with stdenv.lib.maintainers; [ jcumming ];
   };
 }
diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
index fa0a5b47f55c..ba8179d395d7 100644
--- a/pkgs/os-specific/linux/zfs/default.nix
+++ b/pkgs/os-specific/linux/zfs/default.nix
@@ -22,6 +22,7 @@ stdenv.mkDerivation {
     --with-linux=${kernel}/lib/modules/${kernel.version}/build 
     --with-linux-obj=${kernel}/lib/modules/${kernel.version}/build 
     --with-spl=${spl}/libexec/spl/${kernel.version}
+    ${if stdenv.system == "i686-linux"  then "--enable-atomic-spinlocks" else ""}
   '';
 
   meta = {
