From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] fpm2: 0.90.1 -> 0.90.2, fix for nettle_4
Date: Sat, 12 Dec 2026 15:20:06 +0000
Message-ID: <601400.patch.403b085565c7@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/403b085565c798940f389188236ec41eb7744fc5
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212152006.pmVE1CK4qhKHOuMLvw_ofxBhkMQ8JILM2zPDyvKWC_U@z>

---
 pkgs/by-name/fp/fpm2/package.nix | 22 ++++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/fp/fpm2/package.nix b/pkgs/by-name/fp/fpm2/package.nix
index bbcc7f46de56..d98e1b639fbd 100644
--- a/pkgs/by-name/fp/fpm2/package.nix
+++ b/pkgs/by-name/fp/fpm2/package.nix
@@ -2,32 +2,42 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch,
   pkg-config,
   gnupg,
   gtk3,
   libxml2,
-  intltool,
-  nettle,
+  nettle_4,
+  meson,
+  ninja,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fpm2";
-  version = "0.90.1";
+  version = "0.90.2";
 
   src = fetchurl {
     url = "https://als.regnet.cz/fpm2/download/fpm2-${finalAttrs.version}.tar.xz";
-    sha256 = "sha256-G6PF5wlEc19jtqOxBTp/10dQiFYPDO/W6v9Oyzz1lZA=";
+    hash = "sha256-hbKplr2/ZQKLkqjB187tYnh1YFYjRKP2Y5fnzYXXIDA=";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://aur.archlinux.org/cgit/aur.git/plain/fix-nettle-digest.patch?h=fpm2&id=ab5fb15bbfa561771e3e691ad6160796c3f629c9";
+      hash = "sha256-WcR7c8SvzD92KRPcrJDlaVR672P4AFfrtc6Lg3i4z+U=";
+    })
+  ];
+
   nativeBuildInputs = [
+    meson
     pkg-config
-    intltool
+    ninja
   ];
   buildInputs = [
     gnupg
     gtk3
     libxml2
-    nettle
+    nettle_4
   ];
 
   meta = {
