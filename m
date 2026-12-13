From: "beviu" <contact@beviu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] bcachefs-tools: use installFlags and installTarget for the module
Date: Sun, 13 Dec 2026 15:54:59 +0000
Message-ID: <601905.patch.3e0c12593742@nixpkgs.nixlore.dev>
In-Reply-To: <601905@nixpkgs.nixlore.dev>
References: <601905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601905/commits/3e0c12593742020f0d829bbc495f2c4b14a8c5a6
X-GitHub-Login: beviu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bc/bcachefs-tools/kernel-module.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/bc/bcachefs-tools/kernel-module.nix b/pkgs/by-name/bc/bcachefs-tools/kernel-module.nix
index 9acb2b55d5b9..d1983d90971b 100644
--- a/pkgs/by-name/bc/bcachefs-tools/kernel-module.nix
+++ b/pkgs/by-name/bc/bcachefs-tools/kernel-module.nix
@@ -30,12 +30,13 @@ stdenv.mkDerivation {
     "KRUSTFLAGS=--remap-path-prefix=${rustPlatform.rustLibSrc}/=/rust-lib-src/"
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
