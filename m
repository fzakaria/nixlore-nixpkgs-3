From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rdma-core: set correct RUNDIR and SHAREDSTATEDIR
Date: Tue, 30 Jan 2018 06:18:14 +0000
Message-ID: <34407.patch.c208456d3aaf@nixpkgs.nixlore.dev>
In-Reply-To: <34407@nixpkgs.nixlore.dev>
References: <34407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34407/commits/c208456d3aaf9b290a477c6ba415ef38556f3443
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/rdma-core/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/rdma-core/default.nix b/pkgs/os-specific/linux/rdma-core/default.nix
index 5e697bcbb5f7..77f94e544a07 100644
--- a/pkgs/os-specific/linux/rdma-core/default.nix
+++ b/pkgs/os-specific/linux/rdma-core/default.nix
@@ -18,9 +18,13 @@ in stdenv.mkDerivation {
   nativeBuildInputs = [ cmake pkgconfig ];
   buildInputs = [ libnl ethtool nettools libudev python perl ];
 
+  cmakeFlags = [
+    "-DCMAKE_INSTALL_RUNDIR=/run"
+    "-DCMAKE_INSTALL_SHAREDSTATEDIR=/var/lib"
+  ];
+
   postPatch = ''
     substituteInPlace providers/rxe/rxe_cfg.in \
-      --replace '@CMAKE_INSTALL_FULL_SHAREDSTATEDIR@' '/run' \
       --replace ethtool "${ethtool}/bin/ethtool" \
       --replace ifconfig "${nettools}/bin/ifconfig"
   '';
