From: "beviu" <contact@beviu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] bcachefs-tools: use installFlags and installTarget for the module
Date: Mon, 21 Dec 2026 10:49:01 +0000
Message-ID: <605431.patch.670318745ec2@nixpkgs.nixlore.dev>
In-Reply-To: <605431@nixpkgs.nixlore.dev>
References: <605431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605431/commits/670318745ec2fe20d66fbe4888ecf5a590945e1f
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d52a3722bb2d628fb51e117f0f261743d243e930)
---
 pkgs/by-name/bc/bcachefs-tools/kernel-module.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/bc/bcachefs-tools/kernel-module.nix b/pkgs/by-name/bc/bcachefs-tools/kernel-module.nix
index a0fb0ea99ecf..a639f1b8dc9c 100644
--- a/pkgs/by-name/bc/bcachefs-tools/kernel-module.nix
+++ b/pkgs/by-name/bc/bcachefs-tools/kernel-module.nix
@@ -30,12 +30,13 @@ stdenv.mkDerivation {
     "KRUSTFLAGS+=--remap-path-prefix=${rustPlatform.rustLibSrc}/=/rust-lib-src/"
   ];
 
+  installTargets = [ "modules_install" ];
 
-  installPhase = ''
-    runHook preInstall
-    make -C ${kernel.dev}/lib/modules/${kernel.modDirVersion}/build M=$(pwd) modules_install "''${makeFlags[@]}" "''${installFlags[@]}"
-    runHook postInstall
-  '';
+  installFlags = [
+    "-C"
+    "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    "M=$(PWD)"
+  ];
 
   passthru = {
     inherit (bcachefs-tools.passthru) tests;
