From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/26] wireguard: fix eval
Date: Tue, 31 Dec 2019 07:29:41 +0000
Message-ID: <76732.patch.e38b07f256d1@nixpkgs.nixlore.dev>
In-Reply-To: <76732@nixpkgs.nixlore.dev>
References: <76732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76732/commits/e38b07f256d12120646a02594d66333f5ead1831
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/wireguard/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/wireguard/default.nix b/pkgs/os-specific/linux/wireguard/default.nix
index a70e13ff94f9..33b0adb75aa8 100644
--- a/pkgs/os-specific/linux/wireguard/default.nix
+++ b/pkgs/os-specific/linux/wireguard/default.nix
@@ -21,10 +21,11 @@ stdenv.mkDerivation rec {
 
   hardeningDisable = [ "pic" ];
 
-  KERNELDIR = "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build";
-  INSTALL_MOD_PATH = "\${out}";
-
-  env.NIX_CFLAGS = ["-Wno-error=cpp"];
+  env = {
+    NIX_CFLAGS = "-Wno-error=cpp";
+    KERNELDIR = "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build";
+    INSTALL_MOD_PATH = "\${out}";
+  };
 
   nativeBuildInputs = [ perl ] ++ kernel.moduleBuildDependencies;
 
