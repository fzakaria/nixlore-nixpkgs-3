From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop jojosch
Date: Mon, 21 Dec 2026 21:37:07 +0000
Message-ID: <605725.patch.ea5347fdfbcf@nixpkgs.nixlore.dev>
In-Reply-To: <605725@nixpkgs.nixlore.dev>
References: <605725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605725/commits/ea5347fdfbcfff3836247d49e93c98b22eae10e3
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No public nixpkgs contributions since May 2023.
---
 maintainers/maintainer-list.nix                           | 8 --------
 nixos/modules/services/matrix/mjolnir.nix                 | 1 -
 nixos/modules/services/matrix/pantalaimon.nix             | 4 ----
 nixos/tests/dnsdist.nix                                   | 1 -
 nixos/tests/mailhog.nix                                   | 5 +----
 nixos/tests/sabnzbd-module.nix                            | 3 +--
 nixos/tests/sabnzbd.nix                                   | 3 +--
 pkgs/by-name/dn/dnsdist/package.nix                       | 2 +-
 pkgs/by-name/dn/dnsviz/package.nix                        | 2 +-
 pkgs/by-name/ha/haruna/package.nix                        | 5 +----
 pkgs/by-name/je/jellyfin-desktop/package.nix              | 1 -
 pkgs/by-name/je/jellyfin-mpv-shim/package.nix             | 5 +----
 pkgs/by-name/je/jellyfin-web/package.nix                  | 1 -
 pkgs/by-name/je/jellyfin/package.nix                      | 1 -
 pkgs/by-name/ma/mailhog/package.nix                       | 4 +---
 .../matrix-synapse-unwrapped/plugins/mjolnir-antispam.nix | 2 +-
 pkgs/by-name/mj/mjolnir/package.nix                       | 2 +-
 pkgs/by-name/my/mycli/package.nix                         | 2 +-
 pkgs/by-name/oh/oh-my-git/package.nix                     | 2 +-
 pkgs/by-name/pr/protoc-gen-go/package.nix                 | 2 +-
 pkgs/by-name/pr/protoc-gen-twirp/package.nix              | 2 +-
 pkgs/by-name/pr/protoc-gen-twirp_php/package.nix          | 2 +-
 pkgs/by-name/pr/protoc-gen-twirp_typescript/package.nix   | 5 +----
 pkgs/by-name/sa/sabnzbd/package.nix                       | 5 +----
 pkgs/by-name/te/teamspeak6-client/package.nix             | 1 -
 .../python-modules/jellyfin-apiclient-python/default.nix  | 2 +-
 pkgs/development/python-modules/proxy-tools/default.nix   | 2 +-
 pkgs/development/python-modules/pystray/default.nix       | 2 +-
 pkgs/development/python-modules/pywebview/default.nix     | 2 +-
 pkgs/development/python-modules/tlv8/default.nix          | 2 +-
 30 files changed, 22 insertions(+), 59 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 2b190122c8cc..e61e9f5b7027 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14440,14 +14440,6 @@
     github = "Jojo4GH";
     githubId = 36777568;
   };
-  jojosch = {
-    name = "Johannes Schleifenbaum";
-    email = "johannes@js-webcoding.de";
-    matrix = "@jojosch:jswc.de";
-    github = "jojosch";
-    githubId = 327488;
-    keys = [ { fingerprint = "7249 70E6 A661 D84E 8B47  678A 0590 93B1 A278 BCD0"; } ];
-  };
   jokatzke = {
     email = "jokatzke@fastmail.com";
     github = "jokatzke";
diff --git a/nixos/modules/services/matrix/mjolnir.nix b/nixos/modules/services/matrix/mjolnir.nix
index d17634ac9572..b6cb2d4cfb9b 100644
--- a/nixos/modules/services/matrix/mjolnir.nix
+++ b/nixos/modules/services/matrix/mjolnir.nix
@@ -282,6 +282,5 @@ in
 
   meta = {
     doc = ./mjolnir.md;
-    maintainers = with lib.maintainers; [ jojosch ];
   };
 }
diff --git a/nixos/modules/services/matrix/pantalaimon.nix b/nixos/modules/services/matrix/pantalaimon.nix
index edab3dbf39e4..5dd5b429de23 100644
--- a/nixos/modules/services/matrix/pantalaimon.nix
+++ b/nixos/modules/services/matrix/pantalaimon.nix
@@ -67,8 +67,4 @@ in
   config = lib.mkIf (config.services.pantalaimon-headless.instances != { }) {
     systemd.services = lib.mapAttrs' mkPantalaimonService config.services.pantalaimon-headless.instances;
   };
-
-  meta = {
-    maintainers = with lib.maintainers; [ jojosch ];
-  };
 }
diff --git a/nixos/tests/dnsdist.nix b/nixos/tests/dnsdist.nix
index 25f7ed6ce126..693558730b4b 100644
--- a/nixos/tests/dnsdist.nix
+++ b/nixos/tests/dnsdist.nix
@@ -39,7 +39,6 @@ in
 
   base = runTest {
     name = "dnsdist-base";
-    meta.maintainers = with lib.maintainers; [ jojosch ];
 
     nodes.machine = baseConfig;
 
diff --git a/nixos/tests/mailhog.nix b/nixos/tests/mailhog.nix
index 41d4a97abf3a..70b46095e0d1 100644
--- a/nixos/tests/mailhog.nix
+++ b/nixos/tests/mailhog.nix
@@ -1,10 +1,7 @@
 { lib, ... }:
 {
   name = "mailhog";
-  meta.maintainers = with lib.maintainers; [
-    jojosch
-    RTUnreal
-  ];
+  meta.maintainers = with lib.maintainers; [ RTUnreal ];
 
   nodes.machine = _: {
     services.mailhog.enable = true;
diff --git a/nixos/tests/sabnzbd-module.nix b/nixos/tests/sabnzbd-module.nix
index 7a0cbbae928c..0f4797e13207 100644
--- a/nixos/tests/sabnzbd-module.nix
+++ b/nixos/tests/sabnzbd-module.nix
@@ -1,4 +1,4 @@
-{ lib, ... }:
+{ ... }:
 let
   common-config =
     { pkgs, ... }:
@@ -57,7 +57,6 @@ let
 in
 {
   name = "sabnzbd";
-  meta.maintainers = with lib.maintainers; [ jojosch ];
 
   node.pkgsReadOnly = false;
   defaults.nixpkgs.config.allowUnfreePackages = [ "unrar" ];
diff --git a/nixos/tests/sabnzbd.nix b/nixos/tests/sabnzbd.nix
index 20966d69cb35..969e7cfe85f4 100644
--- a/nixos/tests/sabnzbd.nix
+++ b/nixos/tests/sabnzbd.nix
@@ -1,7 +1,6 @@
-{ lib, ... }:
+{ ... }:
 {
   name = "sabnzbd";
-  meta.maintainers = with lib.maintainers; [ jojosch ];
 
   node.pkgsReadOnly = false;
   defaults.nixpkgs.config.allowUnfreePackages = [ "unrar" ];
diff --git a/pkgs/by-name/dn/dnsdist/package.nix b/pkgs/by-name/dn/dnsdist/package.nix
index 51430d39ad87..aa2a44c2bd30 100644
--- a/pkgs/by-name/dn/dnsdist/package.nix
+++ b/pkgs/by-name/dn/dnsdist/package.nix
@@ -124,6 +124,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "dnsdist";
     homepage = "https://dnsdist.org";
     license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ jojosch ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/dn/dnsviz/package.nix b/pkgs/by-name/dn/dnsviz/package.nix
index fd0acf0d11e0..725a1f7835e4 100644
--- a/pkgs/by-name/dn/dnsviz/package.nix
+++ b/pkgs/by-name/dn/dnsviz/package.nix
@@ -52,6 +52,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     '';
     homepage = "https://github.com/dnsviz/dnsviz";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ jojosch ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/ha/haruna/package.nix b/pkgs/by-name/ha/haruna/package.nix
index 182873ae9ff4..fa148e2d348b 100644
--- a/pkgs/by-name/ha/haruna/package.nix
+++ b/pkgs/by-name/ha/haruna/package.nix
@@ -73,10 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
       gpl3Plus
       wtfpl
     ];
-    maintainers = with lib.maintainers; [
-      jojosch
-      kashw2
-    ];
+    maintainers = with lib.maintainers; [ kashw2 ];
     mainProgram = "haruna";
   };
 })
diff --git a/pkgs/by-name/je/jellyfin-desktop/package.nix b/pkgs/by-name/je/jellyfin-desktop/package.nix
index 23e01c8d0ddc..b3d8beb68194 100644
--- a/pkgs/by-name/je/jellyfin-desktop/package.nix
+++ b/pkgs/by-name/je/jellyfin-desktop/package.nix
@@ -96,7 +96,6 @@ stdenv.mkDerivation (finalAttrs: {
       "aarch64-darwin"
     ];
     maintainers = with lib.maintainers; [
-      jojosch
       paumr
       irgolic
     ];
diff --git a/pkgs/by-name/je/jellyfin-mpv-shim/package.nix b/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
index f7e5562abb1c..1785037584dc 100644
--- a/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
+++ b/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
@@ -99,10 +99,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
         # Static Grain and Anime4K AutoDownscalePre shaders
         unlicense
       ];
-    maintainers = with lib.maintainers; [
-      connor-grady
-      jojosch
-    ];
+    maintainers = with lib.maintainers; [ connor-grady ];
     mainProgram = "jellyfin-mpv-shim";
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/je/jellyfin-web/package.nix b/pkgs/by-name/je/jellyfin-web/package.nix
index ffc4702b0377..bcd0997268be 100644
--- a/pkgs/by-name/je/jellyfin-web/package.nix
+++ b/pkgs/by-name/je/jellyfin-web/package.nix
@@ -66,7 +66,6 @@ buildNpmPackage (finalAttrs: {
       nyanloutre
       minijackson
       purcell
-      jojosch
     ];
   };
 })
diff --git a/pkgs/by-name/je/jellyfin/package.nix b/pkgs/by-name/je/jellyfin/package.nix
index 70bc8f18a966..d275d8e202e7 100644
--- a/pkgs/by-name/je/jellyfin/package.nix
+++ b/pkgs/by-name/je/jellyfin/package.nix
@@ -80,7 +80,6 @@ buildDotnetModule (finalAttrs: {
       nyanloutre
       minijackson
       purcell
-      jojosch
     ];
     mainProgram = "jellyfin";
     platforms = finalAttrs.dotnet-runtime.meta.platforms;
diff --git a/pkgs/by-name/ma/mailhog/package.nix b/pkgs/by-name/ma/mailhog/package.nix
index f77602056d8d..11a7e7c973d6 100644
--- a/pkgs/by-name/ma/mailhog/package.nix
+++ b/pkgs/by-name/ma/mailhog/package.nix
@@ -39,9 +39,7 @@ buildGoModule (finalAttrs: {
     mainProgram = "MailHog";
     homepage = "https://github.com/mailhog/MailHog";
     changelog = "https://github.com/mailhog/MailHog/releases/tag/v${finalAttrs.version}";
-    maintainers = with lib.maintainers; [
-      jojosch
-    ];
+    maintainers = [ ];
     license = lib.licenses.mit;
   };
 })
diff --git a/pkgs/by-name/ma/matrix-synapse-unwrapped/plugins/mjolnir-antispam.nix b/pkgs/by-name/ma/matrix-synapse-unwrapped/plugins/mjolnir-antispam.nix
index f537ecb1e6dc..51dab3184372 100644
--- a/pkgs/by-name/ma/matrix-synapse-unwrapped/plugins/mjolnir-antispam.nix
+++ b/pkgs/by-name/ma/matrix-synapse-unwrapped/plugins/mjolnir-antispam.nix
@@ -34,7 +34,7 @@ buildPythonPackage rec {
     '';
     homepage = "https://github.com/matrix-org/mjolnir/blob/main/docs/synapse_module.md";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ jojosch ];
+    maintainers = [ ];
     broken = stdenv.hostPlatform.isDarwin;
   };
 }
diff --git a/pkgs/by-name/mj/mjolnir/package.nix b/pkgs/by-name/mj/mjolnir/package.nix
index 476f0cf11f27..a4dee156b53a 100644
--- a/pkgs/by-name/mj/mjolnir/package.nix
+++ b/pkgs/by-name/mj/mjolnir/package.nix
@@ -90,7 +90,7 @@ stdenv.mkDerivation (finalAttrs: {
       uses across an entire homeserver.
     '';
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ jojosch ];
+    maintainers = [ ];
     mainProgram = "mjolnir";
   };
 })
diff --git a/pkgs/by-name/my/mycli/package.nix b/pkgs/by-name/my/mycli/package.nix
index 7b1049a4ea6e..eb035392a01a 100644
--- a/pkgs/by-name/my/mycli/package.nix
+++ b/pkgs/by-name/my/mycli/package.nix
@@ -91,6 +91,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     '';
     homepage = "http://mycli.net";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ jojosch ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/oh/oh-my-git/package.nix b/pkgs/by-name/oh/oh-my-git/package.nix
index 6915d8dc4d51..162473dc6009 100644
--- a/pkgs/by-name/oh/oh-my-git/package.nix
+++ b/pkgs/by-name/oh/oh-my-git/package.nix
@@ -131,6 +131,6 @@ stdenv.mkDerivation rec {
     mainProgram = "oh-my-git";
     license = lib.licenses.blueOak100;
     platforms = [ "x86_64-linux" ];
-    maintainers = with lib.maintainers; [ jojosch ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/pr/protoc-gen-go/package.nix b/pkgs/by-name/pr/protoc-gen-go/package.nix
index 9f4a0f7ef4cd..92fffb2b4bde 100644
--- a/pkgs/by-name/pr/protoc-gen-go/package.nix
+++ b/pkgs/by-name/pr/protoc-gen-go/package.nix
@@ -28,6 +28,6 @@ buildGoModule (finalAttrs: {
     mainProgram = "protoc-gen-go";
     homepage = "https://google.golang.org/protobuf";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ jojosch ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/pr/protoc-gen-twirp/package.nix b/pkgs/by-name/pr/protoc-gen-twirp/package.nix
index 4e5fe532f04e..ce80b01738f9 100644
--- a/pkgs/by-name/pr/protoc-gen-twirp/package.nix
+++ b/pkgs/by-name/pr/protoc-gen-twirp/package.nix
@@ -32,6 +32,6 @@ buildGoModule rec {
     mainProgram = "protoc-gen-twirp";
     homepage = "https://github.com/twitchtv/twirp";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ jojosch ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/pr/protoc-gen-twirp_php/package.nix b/pkgs/by-name/pr/protoc-gen-twirp_php/package.nix
index 05a0099f7539..9ecae594a974 100644
--- a/pkgs/by-name/pr/protoc-gen-twirp_php/package.nix
+++ b/pkgs/by-name/pr/protoc-gen-twirp_php/package.nix
@@ -28,6 +28,6 @@ buildGoModule (finalAttrs: {
     mainProgram = "protoc-gen-twirp_php";
     homepage = "https://github.com/twirphp/twirp";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ jojosch ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/pr/protoc-gen-twirp_typescript/package.nix b/pkgs/by-name/pr/protoc-gen-twirp_typescript/package.nix
index 5699036e768b..3768afe5099f 100644
--- a/pkgs/by-name/pr/protoc-gen-twirp_typescript/package.nix
+++ b/pkgs/by-name/pr/protoc-gen-twirp_typescript/package.nix
@@ -25,9 +25,6 @@ buildGoModule {
     mainProgram = "protoc-gen-twirp_typescript";
     homepage = "https://github.com/larrymyers/protoc-gen-twirp_typescript";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      jojosch
-      dgollings
-    ];
+    maintainers = with lib.maintainers; [ dgollings ];
   };
 }
diff --git a/pkgs/by-name/sa/sabnzbd/package.nix b/pkgs/by-name/sa/sabnzbd/package.nix
index f79ced345995..f815824fe762 100644
--- a/pkgs/by-name/sa/sabnzbd/package.nix
+++ b/pkgs/by-name/sa/sabnzbd/package.nix
@@ -98,10 +98,7 @@ stdenv.mkDerivation rec {
     homepage = "https://sabnzbd.org";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [
-      booxter
-      jojosch
-    ];
+    maintainers = with lib.maintainers; [ booxter ];
     mainProgram = "sabnzbd";
   };
 }
diff --git a/pkgs/by-name/te/teamspeak6-client/package.nix b/pkgs/by-name/te/teamspeak6-client/package.nix
index 750f6bee5768..97ff258096f2 100644
--- a/pkgs/by-name/te/teamspeak6-client/package.nix
+++ b/pkgs/by-name/te/teamspeak6-client/package.nix
@@ -132,7 +132,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       drafolin
       gepbird
-      jojosch
     ];
     platforms = [ "x86_64-linux" ];
   };
diff --git a/pkgs/development/python-modules/jellyfin-apiclient-python/default.nix b/pkgs/development/python-modules/jellyfin-apiclient-python/default.nix
index fcdc43941ad0..1d5cb946844d 100644
--- a/pkgs/development/python-modules/jellyfin-apiclient-python/default.nix
+++ b/pkgs/development/python-modules/jellyfin-apiclient-python/default.nix
@@ -40,6 +40,6 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/jellyfin/jellyfin-apiclient-python";
     changelog = "https://github.com/jellyfin/jellyfin-apiclient-python/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ jojosch ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/development/python-modules/proxy-tools/default.nix b/pkgs/development/python-modules/proxy-tools/default.nix
index 6579d40a04ac..31ab00dc63c5 100644
--- a/pkgs/development/python-modules/proxy-tools/default.nix
+++ b/pkgs/development/python-modules/proxy-tools/default.nix
@@ -26,6 +26,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/jtushman/proxy_tools";
     description = "Simple (hopefully useful) Proxy (as in the GoF design pattern) implementation for Python";
     license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ jojosch ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pystray/default.nix b/pkgs/development/python-modules/pystray/default.nix
index b7e72d47950d..97eafa4091ed 100644
--- a/pkgs/development/python-modules/pystray/default.nix
+++ b/pkgs/development/python-modules/pystray/default.nix
@@ -75,6 +75,6 @@ buildPythonPackage rec {
     description = "This library allows you to create a system tray icon";
     license = lib.licenses.lgpl3Plus;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ jojosch ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pywebview/default.nix b/pkgs/development/python-modules/pywebview/default.nix
index 1d91b2e83376..723b020c1091 100644
--- a/pkgs/development/python-modules/pywebview/default.nix
+++ b/pkgs/development/python-modules/pywebview/default.nix
@@ -53,7 +53,7 @@ buildPythonPackage rec {
     description = "Lightweight cross-platform wrapper around a webview";
     homepage = "https://github.com/r0x0r/pywebview";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ jojosch ];
+    maintainers = [ ];
     # contains committed jar and dll files
     sourceProvenance = with lib.sourceTypes; [
       binaryBytecode
diff --git a/pkgs/development/python-modules/tlv8/default.nix b/pkgs/development/python-modules/tlv8/default.nix
index 29fd8af309bf..cc495d89cd7a 100644
--- a/pkgs/development/python-modules/tlv8/default.nix
+++ b/pkgs/development/python-modules/tlv8/default.nix
@@ -37,6 +37,6 @@ buildPythonPackage (finalAttrs: {
     '';
     homepage = "https://github.com/jlusiardi/tlv8_python";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ jojosch ];
+    maintainers = [ ];
   };
 })
