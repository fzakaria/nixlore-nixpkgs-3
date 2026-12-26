From: "zeno" <65364211+telometto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qmk-udev-rules: 0.27.13 -> 0.1.23, migrate source to qmk/qmk_udev
Date: Sat, 26 Dec 2026 17:53:37 +0000
Message-ID: <607710.patch.7d544b8745f0@nixpkgs.nixlore.dev>
In-Reply-To: <607710@nixpkgs.nixlore.dev>
References: <607710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607710/commits/7d544b8745f0572a2c4c0cb3a49f3d5e334a884f
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 774adc9d13089aa1933c6cb4879589bc9f719812)

Reason: 0.27.13 gives the user of the active session access to every raw
HID device. Some of these devices carry key presses, so any process of
that user can record what is typed.
---
 pkgs/by-name/qm/qmk-udev-rules/package.nix | 27 ++++++++++------------
 1 file changed, 12 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/qm/qmk-udev-rules/package.nix b/pkgs/by-name/qm/qmk-udev-rules/package.nix
index 4a38d91b65ea..6a8ffff4bc5c 100644
--- a/pkgs/by-name/qm/qmk-udev-rules/package.nix
+++ b/pkgs/by-name/qm/qmk-udev-rules/package.nix
@@ -10,34 +10,31 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qmk-udev-rules";
-  version = "0.27.13";
+  version = "0.1.23";
 
   src = fetchFromGitHub {
     owner = "qmk";
-    repo = "qmk_firmware";
-    tag = finalAttrs.version;
-    hash = "sha256-Zs508OQ0RYCg0f9wqR+VXUmVvhP/jCA3piwRq2ZpR84=";
+    repo = "qmk_udev";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-LpyYjngahl4ws0e8l3cSYiPc23Okiq1uhff/oAj9uMo=";
   };
 
-  dontBuild = true;
-
   nativeBuildInputs = [
     udevCheckHook
   ];
 
-  doInstallCheck = true;
-
-  installPhase = ''
-    runHook preInstall
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
 
-    install -D util/udev/50-qmk.rules $out/lib/udev/rules.d/50-qmk.rules
-
-    runHook postInstall
+  postInstall = ''
+    substituteInPlace $out/lib/udev/rules.d/50-qmk.rules \
+    --replace-fail 'qmk_id %S%p' "$out/lib/udev/qmk_id %S%p"
   '';
 
+  doInstallCheck = true;
+
   meta = {
-    homepage = "https://github.com/qmk/qmk_firmware";
-    description = "Official QMK udev rules list";
+    homepage = "https://github.com/qmk/qmk_udev";
+    description = "Official QMK udev rules and udev helper program";
     platforms = lib.platforms.linux;
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [ miniharinn ];
