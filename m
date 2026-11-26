From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] comet-gog{,_heroic}: drop heroic version pin
Date: Thu, 26 Nov 2026 01:45:00 +0000
Message-ID: <593389.patch.0156bcd5839c@nixpkgs.nixlore.dev>
In-Reply-To: <593389@nixpkgs.nixlore.dev>
References: <593389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593389/commits/0156bcd5839cdfa791f343fac5d0230aec4262bb
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126014500.IsvHDVdPymcCTdCMt7tW5NQN0je1tMUjl75uwWoQtrs@z>

---
 pkgs/by-name/co/comet-gog/package.nix | 29 ++++++++-------------------
 pkgs/top-level/aliases.nix            |  1 +
 pkgs/top-level/all-packages.nix       |  2 --
 3 files changed, 9 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/co/comet-gog/package.nix b/pkgs/by-name/co/comet-gog/package.nix
index 5f4bcc1fca56..6467cbb6b365 100644
--- a/pkgs/by-name/co/comet-gog/package.nix
+++ b/pkgs/by-name/co/comet-gog/package.nix
@@ -1,6 +1,4 @@
 {
-  comet-gog_kind ? "latest",
-
   lib,
   stdenv,
   rustPlatform,
@@ -9,38 +7,22 @@
   pkg-config,
   sqlite,
   aws-lc,
+  versionCheckHook,
 
   meson,
   ninja,
   pkgsCross,
 }:
 
-let
-  versionInfoTable = {
-    "latest" = {
-      version = "0.4.1";
-      srcHash = "sha256-NK3td9huujLM2sSU/gMPV0Bak+i+6BDwre/z/JNlR1M=";
-      cargoHash = "sha256-iOG52ZT1oRjqUVd81UhRdXUgDkIky0qrboZfVJjuoSk=";
-    };
-    # version pin that is compatible with heroic
-    "heroic" = {
-      version = "0.2.0";
-      srcHash = "sha256-LAEt2i/SRABrz+y2CTMudrugifLgHNxkMSdC8PXYF0E=";
-      cargoHash = "sha256-SvDE+QqaSK0+4XgB3bdmqOtwxBDTlf7yckTR8XjmMXc=";
-    };
-  };
-
-  versionInfo = versionInfoTable.${comet-gog_kind};
-in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "comet-gog";
-  inherit (versionInfo) version cargoHash;
+  version = "0.4.1";
 
   src = fetchFromGitHub {
     owner = "imLinguin";
     repo = "comet";
     tag = "v${finalAttrs.version}";
-    hash = versionInfo.srcHash;
+    hash = "sha256-NK3td9huujLM2sSU/gMPV0Bak+i+6BDwre/z/JNlR1M=";
     fetchSubmodules = true;
   };
 
@@ -63,6 +45,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     sqlite
   ];
 
+  cargoHash = "sha256-iOG52ZT1oRjqUVd81UhRdXUgDkIky0qrboZfVJjuoSk=";
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   passthru.dummy-service = stdenv.mkDerivation {
     pname = "galaxy-dummy-service";
     inherit (finalAttrs) version src;
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4ffc1b3f86b0..7289a4cc9b35 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -632,6 +632,7 @@ mapAliases {
   collada2gltf = throw "collada2gltf has been removed from Nixpkgs, as it has been unmaintained upstream for 5 years and does not build with supported GCC versions"; # Added 2025-08-08
   colloid-kde = throw "'colloid-kde' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
   colorstorm = throw "'colorstorm' has been removed because it was unmaintained in nixpkgs and upstream was rewritten."; # Added 2025-06-15
+  comet-gog_heroic = throw "'comet-gog_heroic' has been removed, as Heroic now uses 'comet-gog'"; # Added 2026-11-25
   commonsBcel = warnAlias "'commonsBcel' has been renamed to 'commons-bcel'" commons-bcel; # Added 2026-02-08
   commonsBsf = warnAlias "'commonsBsf' has been renamed to 'commons-bsf'" commons-bsf; # Added 2026-02-08
   commonsCompress = warnAlias "'commonsCompress' has been renamed to 'commons-compress'" commons-compress; # Added 2026-02-08
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 98b7cc9dcdcc..dfab288351a0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1744,8 +1744,6 @@ with pkgs;
 
   cmdpack = callPackages ../tools/misc/cmdpack { };
 
-  comet-gog_heroic = callPackage ../by-name/co/comet-gog/package.nix { comet-gog_kind = "heroic"; };
-
   # The `coreutils` package (in pkgs/by-name) is built with dependencies from
   # bootstrapping. We cannot override it for `coreutils-full`, because that
   # pulls in openssl from the previous stage as well.
