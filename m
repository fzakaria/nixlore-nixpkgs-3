From: "Maciek Starzyk" <mstarzyk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] ghc801: fix xmobar - build without datezone
Date: Wed, 20 Jul 2016 18:55:08 +0000
Message-ID: <17128.patch.f667074a2b42@nixpkgs.nixlore.dev>
In-Reply-To: <17128@nixpkgs.nixlore.dev>
References: <17128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17128/commits/f667074a2b42af481cb9a1fb25e908aee8fd2370
X-GitHub-Login: ghost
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
