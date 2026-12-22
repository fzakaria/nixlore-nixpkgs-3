From: "melis" <hazelerkmen14@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freenect: install udev rules on Linux
Date: Tue, 22 Dec 2026 04:39:29 +0000
Message-ID: <605851.patch.e11f9e8bfa61@nixpkgs.nixlore.dev>
In-Reply-To: <605851@nixpkgs.nixlore.dev>
References: <605851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605851/commits/e11f9e8bfa615f659dc85e132db9fc9ffda9cb88
X-GitHub-Login: hazelmelis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freenect/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/fr/freenect/package.nix b/pkgs/by-name/fr/freenect/package.nix
index 4f7d2fc8a9dc..472200bec946 100644
--- a/pkgs/by-name/fr/freenect/package.nix
+++ b/pkgs/by-name/fr/freenect/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  udevCheckHook,
   cmake,
   libusb1,
   pkg-config,
@@ -48,6 +49,18 @@ stdenv.mkDerivation (finalAttrs: {
         "wrappers/cpp/CMakeLists.txt"
       ];
 
+  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
+    mkdir -p "$out/etc/udev/rules.d"
+    cp ${finalAttrs.src}/platform/linux/udev/51-kinect.rules $out/etc/udev/rules.d/
+
+    substituteInPlace "$out/etc/udev/rules.d/51-kinect.rules" \
+      --replace-fail 'MODE="0666"' 'MODE="0660", TAG+="uaccess"'
+  '';
+
+  nativeInstallCheckInputs = [ udevCheckHook ];
+
+  doInstallCheck = true;
+
   meta = {
     description = "Drivers and libraries for the Xbox Kinect device on Windows, Linux, and macOS";
     homepage = "https://github.com/OpenKinect/libfreenect";
