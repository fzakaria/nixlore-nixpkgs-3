From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] haskell-bustle: simplify the override now that those changes are in cabal2nix
Date: Wed, 22 Jan 2020 20:16:16 +0000
Message-ID: <78319.patch.cab978a7699f@nixpkgs.nixlore.dev>
In-Reply-To: <78319@nixpkgs.nixlore.dev>
References: <78319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78319/commits/cab978a7699f788a080283c6b511adbd5279aaa3
X-GitHub-Login: anna328p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might be of interest to @jtojnar.
---
 .../haskell-modules/configuration-common.nix  | 55 +++++++------------
 1 file changed, 20 insertions(+), 35 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 8f127e9490de..5e43d516e911 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -602,41 +602,26 @@ self: super: {
   # https://github.com/athanclark/sets/issues/2
   sets = dontCheck super.sets;
 
-  bustle = pkgs.lib.pipe super.bustle [
-    # Do not build hgettext as it is broken
-    # https://gitlab.freedesktop.org/bustle/bustle/issues/13
-    (bustle: bustle.override { hgettext = null; })
-    (bustle: disableCabalFlag bustle "hgettext")
-
-    # Bustle specifies OtherLicense even though the code is actually LGPL
-    # https://gitlab.freedesktop.org/bustle/bustle/merge_requests/17
-    (bustle: bustle.overrideAttrs (attrs: {
-      meta = builtins.removeAttrs attrs.meta [ "hydraPlatforms" ] // {
-        license = pkgs.lib.licenses.lgpl21Plus;
-      };
-    }))
-
-    # Install icons, metadata and cli program.
-    (bustle: overrideCabal bustle (drv: {
-      buildDepends = [ pkgs.libpcap ];
-      buildTools = with pkgs.buildPackages; [ gettext perl help2man ];
-      patches = [
-        # fix build
-        # https://gitlab.freedesktop.org/bustle/bustle/merge_requests/14
-        (pkgs.fetchpatch {
-          url = "https://gitlab.freedesktop.org/bustle/bustle/commit/ee4b81cbc232d47ba9940f1987777b17452e71ff.patch";
-          sha256 = "0v9cvbmrma5jcqcg1narpm1549h0cg8mr6i00qxmq0x6hs04dnwa";
-        })
-        (pkgs.fetchpatch {
-          url = "https://gitlab.freedesktop.org/bustle/bustle/commit/aae6843f51f54679d440fb3813e61355dc8406b9.patch";
-          sha256 = "1a8hr38hd1gdkqhsy56hyl7njw8ci79iigr81aalkb7hn4ckvh2a";
-        })
-      ];
-      postInstall = ''
-        make install PREFIX=$out
-      '';
-    }))
-  ];
+  # Install icons, metadata and cli program.
+  bustle = overrideCabal super.bustle (drv: {
+    buildDepends = [ pkgs.libpcap ];
+    buildTools = with pkgs.buildPackages; [ gettext perl help2man ];
+    patches = [
+      # fix build
+      # https://gitlab.freedesktop.org/bustle/bustle/merge_requests/14
+      (pkgs.fetchpatch {
+        url = "https://gitlab.freedesktop.org/bustle/bustle/commit/ee4b81cbc232d47ba9940f1987777b17452e71ff.patch";
+        sha256 = "0v9cvbmrma5jcqcg1narpm1549h0cg8mr6i00qxmq0x6hs04dnwa";
+      })
+      (pkgs.fetchpatch {
+        url = "https://gitlab.freedesktop.org/bustle/bustle/commit/aae6843f51f54679d440fb3813e61355dc8406b9.patch";
+        sha256 = "1a8hr38hd1gdkqhsy56hyl7njw8ci79iigr81aalkb7hn4ckvh2a";
+      })
+    ];
+    postInstall = ''
+      make install PREFIX=$out
+    '';
+  });
 
   # Byte-compile elisp code for Emacs.
   ghc-mod = overrideCabal super.ghc-mod (drv: {
