From: "Maciek Starzyk" <mstarzyk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghc801: fix xmobar - build without datezone
Date: Sun, 05 Jun 2016 16:48:56 +0000
Message-ID: <16010.patch.1a770e2b892b@nixpkgs.nixlore.dev>
In-Reply-To: <16010@nixpkgs.nixlore.dev>
References: <16010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16010/commits/1a770e2b892bc1e95206913482e618bb25cec5ce
X-GitHub-Login: mstarzyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../configuration-ghc-8.0.x.nix                | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.0.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.0.x.nix
index 292d8d746806..801b6f7f467a 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-8.0.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-8.0.x.nix
@@ -53,4 +53,22 @@ self: super: {
     license = pkgs.stdenv.lib.licenses.bsd3;
   }) {};
 
+  # Remove upper limit of dependency on time < 1.6
+  # Fix overlapping instance in tests.
+  libmpd = overrideCabal super.libmpd (drv: {
+     preConfigure = ''
+        sed -i -e 's,time .* < *1.6,time >= 1.5,' libmpd.cabal
+        sed -i -e '54s/instance /instance {-# OVERLAPS #-}/' tests/Arbitrary.hs
+     '';
+  });
+
+  xmobar = (overrideCabal super.xmobar (drv: {
+    # Skip -fwith_datezone
+    configureFlags = [ "-fwith_xft" "-fwith_utf8" "-fwith_inotify"
+                       "-fwith_iwlib" "-fwith_mpd" "-fwith_alsa"
+                       "-fwith_mpris" "-fwith_dbus" "-fwith_xpm" ];
+  })).override {
+     timezone-series = null;
+     timezone-olson = null;
+  };
 }
