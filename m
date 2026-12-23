From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linuxPackages.xpadneo: install udev rules
Date: Wed, 23 Dec 2026 23:18:39 +0000
Message-ID: <606692.patch.b77710493ace@nixpkgs.nixlore.dev>
In-Reply-To: <606692@nixpkgs.nixlore.dev>
References: <606692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606692/commits/b77710493acecfc68654f33eb888153aa9b4d473
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/xpadneo/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/os-specific/linux/xpadneo/default.nix b/pkgs/os-specific/linux/xpadneo/default.nix
index 653f46e45c3f..ede1abb31555 100644
--- a/pkgs/os-specific/linux/xpadneo/default.nix
+++ b/pkgs/os-specific/linux/xpadneo/default.nix
@@ -6,6 +6,7 @@
   kernelModuleMakeFlags,
   nixosTests,
   nix-update-script,
+  udevCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -36,6 +37,13 @@ stdenv.mkDerivation (finalAttrs: {
   installFlags = [ "INSTALL_MOD_PATH=${placeholder "out"}" ];
   installTargets = [ "modules_install" ];
 
+  postInstall = ''
+    install -Dm644 ../etc-udev-rules.d/*.rules -t $out/lib/udev/rules.d
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ udevCheckHook ];
+
   passthru = {
     tests.xpadneo = nixosTests.xpadneo;
     updateScript = nix-update-script {
