From: =?utf-8?q?Manuel_B=C3=A4renz?= <manuel@enigmage.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] WIP: Unbreak ghcide and bump haskell-lsp version
Date: Tue, 10 Dec 2019 17:22:40 +0000
Message-ID: <75449.patch.6417091a9680@nixpkgs.nixlore.dev>
In-Reply-To: <75449@nixpkgs.nixlore.dev>
References: <75449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75449/commits/6417091a9680ae5a4226968870214e9995116064
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix          | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 90030c0c8d1a..1eabf79f3d2e 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -308,6 +308,7 @@ self: super: {
   hgdbmi = dontCheck super.hgdbmi;
   hi = dontCheck super.hi;
   hierarchical-clustering = dontCheck super.hierarchical-clustering;
+  hie-bios = dontCheck super.hie-bios;                  # https://github.com/mpickering/hie-bios/issues/25#issuecomment-567011935
   hlibgit2 = disableHardening super.hlibgit2 [ "format" ];
   hmatrix-tests = dontCheck super.hmatrix-tests;
   hquery = dontCheck super.hquery;
@@ -1323,8 +1324,10 @@ self: super: {
   spacecookie = super.spacecookie.override { systemd = self.systemd_2_2_0; };
 
   # ghcide needs the latest versions of haskell-lsp.
-  ghcide = super.ghcide.override { haskell-lsp = self.haskell-lsp_0_18_0_0; lsp-test = self.lsp-test_0_8_2_0; };
-  haskell-lsp_0_18_0_0 = super.haskell-lsp_0_18_0_0.override { haskell-lsp-types = self.haskell-lsp-types_0_18_0_0; };
-  lsp-test_0_8_2_0 = (dontCheck super.lsp-test_0_8_2_0).override { haskell-lsp = self.haskell-lsp_0_18_0_0; };
-
+  ghcide = doJailbreak (super.ghcide.override {
+    haskell-lsp = super.haskell-lsp_0_19_0_0.override { # This is in fact a version too new.
+      haskell-lsp-types = super.haskell-lsp-types_0_19_0_0;
+    };
+    hie-bios = self.hie-bios;
+  });
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
