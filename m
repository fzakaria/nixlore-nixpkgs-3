From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] treewide: fix meta.mainProgram values
Date: Tue, 29 Dec 2026 04:55:55 +0000
Message-ID: <608806.patch.d6b690f4ea47@nixpkgs.nixlore.dev>
In-Reply-To: <608806@nixpkgs.nixlore.dev>
References: <608806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608806/commits/d6b690f4ea471395607db0eed69afa2b1dace095
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (DeepSeek V4.1 Flash)
---
 pkgs/by-name/ce/certi/package.nix                      | 2 +-
 pkgs/by-name/cl/cloudrecon/package.nix                 | 2 +-
 pkgs/by-name/co/connman/package.nix                    | 2 +-
 pkgs/by-name/co/corundum/package.nix                   | 1 +
 pkgs/by-name/ex/exiflooter/package.nix                 | 2 +-
 pkgs/by-name/fr/frequest/package.nix                   | 2 +-
 pkgs/by-name/go/go365/package.nix                      | 2 +-
 pkgs/by-name/li/libgpg-error/package.nix               | 2 +-
 pkgs/by-name/mk/mkvtoolnix/package.nix                 | 2 +-
 pkgs/by-name/mu/mupdf/package.nix                      | 2 +-
 pkgs/by-name/nv/nvmetcfg/package.nix                   | 2 +-
 pkgs/by-name/op/open-scq30/package.nix                 | 2 +-
 pkgs/by-name/pa/paralus-cli/package.nix                | 2 +-
 pkgs/by-name/pa/passwdqc/package.nix                   | 1 -
 pkgs/by-name/sc/scss-lint/package.nix                  | 1 +
 pkgs/by-name/sn/snowcrash/package.nix                  | 2 +-
 pkgs/by-name/ss/ssh-copy-id/package.nix                | 1 +
 pkgs/by-name/sy/synergy/package.nix                    | 2 +-
 pkgs/by-name/ta/tang/package.nix                       | 2 +-
 pkgs/by-name/ta/taskjuggler/package.nix                | 1 +
 pkgs/by-name/te/terraform-landscape/package.nix        | 1 +
 pkgs/by-name/to/toluapp/package.nix                    | 2 +-
 pkgs/by-name/to/topfew/package.nix                     | 2 +-
 pkgs/by-name/vi/virtualbox/package.nix                 | 2 +-
 pkgs/by-name/xc/xcode-install/package.nix              | 1 +
 pkgs/development/python-modules/inscriptis/default.nix | 2 +-
 pkgs/development/python-modules/uplc/default.nix       | 2 +-
 pkgs/development/rocm-modules/7/llvm/default.nix       | 1 +
 pkgs/os-specific/linux/klibc/shrunk.nix                | 2 +-
 29 files changed, 28 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/ce/certi/package.nix b/pkgs/by-name/ce/certi/package.nix
index 44abc8c97ba4..0bd996875123 100644
--- a/pkgs/by-name/ce/certi/package.nix
+++ b/pkgs/by-name/ce/certi/package.nix
@@ -35,6 +35,6 @@ python3.pkgs.buildPythonApplication {
     homepage = "https://github.com/zer1t0/certi";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ fab ];
-    mainProgram = "certi";
+    mainProgram = "certi.py";
   };
 }
diff --git a/pkgs/by-name/cl/cloudrecon/package.nix b/pkgs/by-name/cl/cloudrecon/package.nix
index a7ec070acdb7..0724a5235ee4 100644
--- a/pkgs/by-name/cl/cloudrecon/package.nix
+++ b/pkgs/by-name/cl/cloudrecon/package.nix
@@ -28,6 +28,6 @@ buildGoModule (finalAttrs: {
     changelog = "https://github.com/g0ldencybersec/CloudRecon/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
-    mainProgram = "cloudrecon";
+    mainProgram = "CloudRecon";
   };
 })
diff --git a/pkgs/by-name/co/connman/package.nix b/pkgs/by-name/co/connman/package.nix
index 530daeb8c32c..6d405f934298 100644
--- a/pkgs/by-name/co/connman/package.nix
+++ b/pkgs/by-name/co/connman/package.nix
@@ -191,7 +191,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Daemon for managing internet connections";
     homepage = "https://git.kernel.org/pub/scm/network/connman/connman.git/about/";
     license = lib.licenses.gpl2Only;
-    mainProgram = "connmanctl";
+    mainProgram = if enableClient then "connmanctl" else "connmand";
     maintainers = [ ];
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/co/corundum/package.nix b/pkgs/by-name/co/corundum/package.nix
index ef8880aadc2c..d7b5e01ed9f9 100644
--- a/pkgs/by-name/co/corundum/package.nix
+++ b/pkgs/by-name/co/corundum/package.nix
@@ -12,6 +12,7 @@ bundlerApp {
   passthru.updateScript = null;
 
   meta = {
+    mainProgram = "corundum-skel";
     description = "Tool and libraries for maintaining Ruby gems";
     homepage = "https://github.com/nyarly/corundum";
     license = lib.licenses.mit;
diff --git a/pkgs/by-name/ex/exiflooter/package.nix b/pkgs/by-name/ex/exiflooter/package.nix
index 83f156e0b55b..f64641595bca 100644
--- a/pkgs/by-name/ex/exiflooter/package.nix
+++ b/pkgs/by-name/ex/exiflooter/package.nix
@@ -28,6 +28,6 @@ buildGoModule (finalAttrs: {
     changelog = "https://github.com/aydinnyunus/exifLooter/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ octodi ];
-    mainProgram = "exiflooter";
+    mainProgram = "exifLooter";
   };
 })
diff --git a/pkgs/by-name/fr/frequest/package.nix b/pkgs/by-name/fr/frequest/package.nix
index b643360df0f2..08ce28177698 100644
--- a/pkgs/by-name/fr/frequest/package.nix
+++ b/pkgs/by-name/fr/frequest/package.nix
@@ -70,6 +70,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ eliandoran ];
     platforms = lib.platforms.linux;
-    mainProgram = "frequest";
+    mainProgram = "FRequest";
   };
 })
diff --git a/pkgs/by-name/go/go365/package.nix b/pkgs/by-name/go/go365/package.nix
index c55fce455215..88a8ee6d7de9 100644
--- a/pkgs/by-name/go/go365/package.nix
+++ b/pkgs/by-name/go/go365/package.nix
@@ -28,6 +28,6 @@ buildGoModule (finalAttrs: {
     changelog = "https://github.com/optiv/Go365/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
-    mainProgram = "Go365";
+    mainProgram = if stdenv.hostPlatform.isDarwin then "Go365" else "go365";
   };
 })
diff --git a/pkgs/by-name/li/libgpg-error/package.nix b/pkgs/by-name/li/libgpg-error/package.nix
index 5ab444667c1e..9f66780e8f7b 100644
--- a/pkgs/by-name/li/libgpg-error/package.nix
+++ b/pkgs/by-name/li/libgpg-error/package.nix
@@ -110,7 +110,7 @@ stdenv.mkDerivation (
         homepage = "https://www.gnupg.org/software/libgpg-error/index.html";
         changelog = "https://git.gnupg.org/cgi-bin/gitweb.cgi?p=libgpg-error.git;a=blob;f=NEWS;hb=refs/tags/libgpg-error-${finalAttrs.version}";
         description = "Small library that defines common error values for all GnuPG components";
-        mainProgram = "gen-posix-lock-obj";
+        mainProgram = if genPosixLockObjOnly then "gen-posix-lock-obj" else "gpg-error";
 
         longDescription = ''
           Libgpg-error is a small library that defines common error values
diff --git a/pkgs/by-name/mk/mkvtoolnix/package.nix b/pkgs/by-name/mk/mkvtoolnix/package.nix
index d98aaf0d141f..90e6b417295a 100644
--- a/pkgs/by-name/mk/mkvtoolnix/package.nix
+++ b/pkgs/by-name/mk/mkvtoolnix/package.nix
@@ -139,7 +139,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Cross-platform tools for Matroska";
     homepage = "https://mkvtoolnix.download/";
     license = lib.licenses.gpl2Only;
-    mainProgram = if withGUI then "mkvtoolnix-gui" else "mkvtoolnix";
+    mainProgram = if withGUI then "mkvtoolnix-gui" else "mkvmerge";
     maintainers = with lib.maintainers; [
       rnhmjoj
     ];
diff --git a/pkgs/by-name/mu/mupdf/package.nix b/pkgs/by-name/mu/mupdf/package.nix
index f9218e120690..39a8a132eb09 100644
--- a/pkgs/by-name/mu/mupdf/package.nix
+++ b/pkgs/by-name/mu/mupdf/package.nix
@@ -305,6 +305,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [ fpletz ];
     platforms = lib.platforms.unix;
-    mainProgram = "mupdf";
+    mainProgram = if enableGL || enableX11 then "mupdf" else "mutool";
   };
 })
diff --git a/pkgs/by-name/nv/nvmetcfg/package.nix b/pkgs/by-name/nv/nvmetcfg/package.nix
index 14027a24e4af..905ef78fa005 100644
--- a/pkgs/by-name/nv/nvmetcfg/package.nix
+++ b/pkgs/by-name/nv/nvmetcfg/package.nix
@@ -27,7 +27,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/vifino/nvmetcfg";
     license = lib.licenses.isc;
     maintainers = with lib.maintainers; [ nickcao ];
-    mainProgram = "nvmetcfg";
+    mainProgram = "nvmet";
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/op/open-scq30/package.nix b/pkgs/by-name/op/open-scq30/package.nix
index 6a5595919b70..0dc00a8f2385 100644
--- a/pkgs/by-name/op/open-scq30/package.nix
+++ b/pkgs/by-name/op/open-scq30/package.nix
@@ -92,6 +92,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     changelog = "https://github.com/Oppzippy/OpenSCQ30/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ mkg20001 ];
-    mainProgram = "open-scq30";
+    mainProgram = "openscq30-gui";
   };
 })
diff --git a/pkgs/by-name/pa/paralus-cli/package.nix b/pkgs/by-name/pa/paralus-cli/package.nix
index 59d87a5c9454..8d8e155023aa 100644
--- a/pkgs/by-name/pa/paralus-cli/package.nix
+++ b/pkgs/by-name/pa/paralus-cli/package.nix
@@ -34,6 +34,6 @@ buildGoModule (finalAttrs: {
     homepage = "https://www.paralus.io/";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ kashw2 ];
-    mainProgram = "paralus";
+    mainProgram = "cli";
   };
 })
diff --git a/pkgs/by-name/pa/passwdqc/package.nix b/pkgs/by-name/pa/passwdqc/package.nix
index e0d48f7361e9..667588d12f2a 100644
--- a/pkgs/by-name/pa/passwdqc/package.nix
+++ b/pkgs/by-name/pa/passwdqc/package.nix
@@ -65,7 +65,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Passphrase strength checking and enforcement";
     license = lib.licenses.bsd3;
     maintainers = [ ];
-    mainProgram = "passwdqc";
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/sc/scss-lint/package.nix b/pkgs/by-name/sc/scss-lint/package.nix
index 99050ed45ac4..1cc3369b2111 100644
--- a/pkgs/by-name/sc/scss-lint/package.nix
+++ b/pkgs/by-name/sc/scss-lint/package.nix
@@ -12,6 +12,7 @@ bundlerApp {
   passthru.updateScript = bundlerUpdateScript "scss-lint";
 
   meta = {
+    mainProgram = "scss-lint";
     description = "Tool to help keep your SCSS files clean and readable";
     homepage = "https://github.com/brigade/scss-lint";
     license = lib.licenses.mit;
diff --git a/pkgs/by-name/sn/snowcrash/package.nix b/pkgs/by-name/sn/snowcrash/package.nix
index 2009396fec73..d5c7db4eb15d 100644
--- a/pkgs/by-name/sn/snowcrash/package.nix
+++ b/pkgs/by-name/sn/snowcrash/package.nix
@@ -29,6 +29,6 @@ buildGoModule rec {
     homepage = "https://github.com/redcode-labs/SNOWCRASH";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
-    mainProgram = "SNOWCRASH";
+    mainProgram = if stdenv.hostPlatform.isDarwin then "SNOWCRASH" else pname;
   };
 }
diff --git a/pkgs/by-name/ss/ssh-copy-id/package.nix b/pkgs/by-name/ss/ssh-copy-id/package.nix
index 19e858424147..63194d2f34e8 100644
--- a/pkgs/by-name/ss/ssh-copy-id/package.nix
+++ b/pkgs/by-name/ss/ssh-copy-id/package.nix
@@ -15,6 +15,7 @@ runCommand "ssh-copy-id-${openssh.version}"
     meta = openssh.meta // {
       description = "Tool to copy SSH public keys to a remote machine";
       priority = (openssh.meta.priority or lib.meta.defaultPriority) - 1;
+      mainProgram = "ssh-copy-id";
     };
   }
   ''
diff --git a/pkgs/by-name/sy/synergy/package.nix b/pkgs/by-name/sy/synergy/package.nix
index 386336e787cd..9015fffdd7d0 100644
--- a/pkgs/by-name/sy/synergy/package.nix
+++ b/pkgs/by-name/sy/synergy/package.nix
@@ -141,7 +141,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Share one mouse and keyboard between multiple computers";
     homepage = "https://symless.com/synergy";
     changelog = "https://github.com/symless/synergy/blob/${finalAttrs.version}/ChangeLog";
-    mainProgram = lib.optionalString (!withGUI) "synergyc";
+    mainProgram = if withGUI then "synergy" else "synergyc";
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [ talyz ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/ta/tang/package.nix b/pkgs/by-name/ta/tang/package.nix
index 6b7980be892a..1612c1aaa454 100644
--- a/pkgs/by-name/ta/tang/package.nix
+++ b/pkgs/by-name/ta/tang/package.nix
@@ -72,6 +72,6 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/latchset/tang/releases/tag/v${finalAttrs.version}";
     maintainers = with lib.maintainers; [ fpletz ];
     license = lib.licenses.gpl3Plus;
-    mainProgram = "tangd";
+    mainProgram = "tang-show-keys";
   };
 })
diff --git a/pkgs/by-name/ta/taskjuggler/package.nix b/pkgs/by-name/ta/taskjuggler/package.nix
index 76577e5097dc..754acc058b1f 100644
--- a/pkgs/by-name/ta/taskjuggler/package.nix
+++ b/pkgs/by-name/ta/taskjuggler/package.nix
@@ -24,6 +24,7 @@ bundlerApp {
   passthru.updateScript = bundlerUpdateScript "taskjuggler";
 
   meta = {
+    mainProgram = "tj3";
     description = "Modern and powerful project management tool";
     homepage = "https://taskjuggler.org/";
     license = lib.licenses.gpl2;
diff --git a/pkgs/by-name/te/terraform-landscape/package.nix b/pkgs/by-name/te/terraform-landscape/package.nix
index 152f4bd42e76..d6299f9bc97a 100644
--- a/pkgs/by-name/te/terraform-landscape/package.nix
+++ b/pkgs/by-name/te/terraform-landscape/package.nix
@@ -13,6 +13,7 @@ bundlerApp {
   passthru.updateScript = bundlerUpdateScript "terraform-landscape";
 
   meta = {
+    mainProgram = "landscape";
     description = "Improve Terraform's plan output to be easier to read and understand";
     homepage = "https://github.com/coinbase/terraform-landscape";
     license = with lib.licenses; asl20;
diff --git a/pkgs/by-name/to/toluapp/package.nix b/pkgs/by-name/to/toluapp/package.nix
index b0cebcfca424..fefa28042964 100644
--- a/pkgs/by-name/to/toluapp/package.nix
+++ b/pkgs/by-name/to/toluapp/package.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/LuaDist/toluapp";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ colinsane ];
-    mainProgram = "tolua++";
+    mainProgram = "toluapp";
     platforms = with lib.platforms; unix;
   };
 })
diff --git a/pkgs/by-name/to/topfew/package.nix b/pkgs/by-name/to/topfew/package.nix
index 906bd91cfaa2..d6f0df283a5a 100644
--- a/pkgs/by-name/to/topfew/package.nix
+++ b/pkgs/by-name/to/topfew/package.nix
@@ -35,6 +35,6 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/timbray/topfew";
     maintainers = with lib.maintainers; [ liberodark ];
     license = lib.licenses.gpl3Only;
-    mainProgram = "tf";
+    mainProgram = "topfew";
   };
 })
diff --git a/pkgs/by-name/vi/virtualbox/package.nix b/pkgs/by-name/vi/virtualbox/package.nix
index 63b3c37fce56..b7ca658c9841 100644
--- a/pkgs/by-name/vi/virtualbox/package.nix
+++ b/pkgs/by-name/vi/virtualbox/package.nix
@@ -439,6 +439,6 @@ stdenv_32bit.mkDerivation (finalAttrs: {
       parthy
     ];
     platforms = [ "x86_64-linux" ];
-    mainProgram = "VirtualBox";
+    mainProgram = if headless then "VBoxManage" else "VirtualBox";
   };
 })
diff --git a/pkgs/by-name/xc/xcode-install/package.nix b/pkgs/by-name/xc/xcode-install/package.nix
index 04aeb82b1b11..7820e5bd7d04 100644
--- a/pkgs/by-name/xc/xcode-install/package.nix
+++ b/pkgs/by-name/xc/xcode-install/package.nix
@@ -12,6 +12,7 @@ bundlerApp {
   passthru.updateScript = bundlerUpdateScript "xcode-install";
 
   meta = {
+    mainProgram = "xcversion";
     description = "Install and update your Xcodes automatically";
     homepage = "https://github.com/xcpretty/xcode-install";
     platforms = lib.platforms.unix;
diff --git a/pkgs/development/python-modules/inscriptis/default.nix b/pkgs/development/python-modules/inscriptis/default.nix
index 3fb1e747349c..3a28a5dbac36 100644
--- a/pkgs/development/python-modules/inscriptis/default.nix
+++ b/pkgs/development/python-modules/inscriptis/default.nix
@@ -43,7 +43,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "HTML to text converter";
-    mainProgram = "inscript.py";
+    mainProgram = "inscript";
     homepage = "https://github.com/weblyzard/inscriptis";
     changelog = "https://github.com/weblyzard/inscriptis/releases/tag/${src.tag}";
     license = lib.licenses.asl20;
diff --git a/pkgs/development/python-modules/uplc/default.nix b/pkgs/development/python-modules/uplc/default.nix
index 31a18e3c13fc..4d4be66ae8f9 100644
--- a/pkgs/development/python-modules/uplc/default.nix
+++ b/pkgs/development/python-modules/uplc/default.nix
@@ -55,6 +55,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/OpShin/uplc";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ aciceri ];
-    mainProgram = "opshin";
+    mainProgram = "uplc";
   };
 }
diff --git a/pkgs/development/rocm-modules/7/llvm/default.nix b/pkgs/development/rocm-modules/7/llvm/default.nix
index 4fbb9fb0d1c9..deadc2a5b48c 100644
--- a/pkgs/development/rocm-modules/7/llvm/default.nix
+++ b/pkgs/development/rocm-modules/7/llvm/default.nix
@@ -557,6 +557,7 @@ overrideLlvmPackagesRocm (s: {
       libllvm = llvm;
       isClang = true;
       isGNU = false;
+      meta = clang-unwrapped.meta // llvmMeta;
     };
   compiler-rt-libc = s.prev.compiler-rt-libc.overrideAttrs (old: {
     patches = [
diff --git a/pkgs/os-specific/linux/klibc/shrunk.nix b/pkgs/os-specific/linux/klibc/shrunk.nix
index 9f85cc7290c2..de5488eb3a5a 100644
--- a/pkgs/os-specific/linux/klibc/shrunk.nix
+++ b/pkgs/os-specific/linux/klibc/shrunk.nix
@@ -22,5 +22,5 @@ stdenv.mkDerivation {
   ''; # */
   allowedReferences = [ "out" ];
 
-  inherit (klibc) meta;
+  meta = builtins.removeAttrs klibc.meta [ "mainProgram" ];
 }
