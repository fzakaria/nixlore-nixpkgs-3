From: =?utf-8?q?Hajo_M=C3=B6ller?= <dasjoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zfs: 0.6.5.2 -> 0.6.5.3
Date: Thu, 15 Oct 2015 23:30:24 +0000
Message-ID: <10407.patch.dfb460a831d5@nixpkgs.nixlore.dev>
In-Reply-To: <10407@nixpkgs.nixlore.dev>
References: <10407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10407/commits/dfb460a831d516f85028f6bae1847c7fb3f46428
X-GitHub-Login: dasjoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/zfs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
index 4a1268cc6b1f..28fc35efbd46 100644
--- a/pkgs/os-specific/linux/zfs/default.nix
+++ b/pkgs/os-specific/linux/zfs/default.nix
@@ -20,13 +20,13 @@ assert buildKernel -> kernel != null && spl != null;
 stdenv.mkDerivation rec {
   name = "zfs-${configFile}-${version}${optionalString buildKernel "-${kernel.version}"}";
 
-  version = "0.6.5.2";
+  version = "0.6.5.3";
 
   src = fetchFromGitHub {
     owner = "zfsonlinux";
     repo = "zfs";
     rev = "zfs-${version}";
-    sha256 = "0246cypa65rjm8j2123al4x4cwpydqwqrg828pxcpk08v1djy3v1";
+    sha256 = "1hq65kq50hzhd1zqgyzqq2whg1fckigq8jmhhdsnbwrwmx5y76lh";
   };
 
   patches = [ ./nix-build.patch ];
