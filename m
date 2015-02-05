From: "John Wiegley" <johnw@newartisans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Port over Haskell fixes relating to Darwin to NG
Date: Thu, 05 Feb 2015 00:21:11 +0000
Message-ID: <6162.patch.63d186876cbe@nixpkgs.nixlore.dev>
In-Reply-To: <6162@nixpkgs.nixlore.dev>
References: <6162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6162/commits/63d186876cbe33fda8a6a5761b1d7b649be9885d
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix       | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index c273db7884b4..c53fe44a5213 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -43,6 +43,20 @@ self: super: {
     hinotify = if pkgs.stdenv.isLinux then self.hinotify else self.fsnotify;
   };
 
+  fsnotify = overrideCabal (super.fsnotify.override {
+    hinotify = if pkgs.stdenv.isLinux then self.hinotify else self.hfsevents;
+  }) (drv: {
+    doCheck = !pkgs.stdenv.isDarwin;
+  });
+
+  system-fileio = overrideCabal super.system-fileio (drv: {
+    doCheck = !pkgs.stdenv.isDarwin;
+  });
+
+  c2hs = overrideCabal super.c2hs (drv: {
+    doCheck = !pkgs.stdenv.isDarwin;
+  });
+
   # Depends on code distributed under a non-free license.
   bindings-yices = dontDistribute super.bindings-yices;
   yices = dontDistribute super.yices;
