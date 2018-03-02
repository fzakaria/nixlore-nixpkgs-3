From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] cabal2nix: add overrides to fix the build
Date: Fri, 02 Mar 2018 09:02:34 +0000
Message-ID: <36204.patch.9d8dc0f6a342@nixpkgs.nixlore.dev>
In-Reply-To: <36204@nixpkgs.nixlore.dev>
References: <36204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36204/commits/9d8dc0f6a342333905131153c864119418d9d2c7
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix           | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index a2f955255012..b687e03ed58e 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -939,9 +939,15 @@ self: super: {
     path-io = self.path-io_1_3_3;
     unliftio = self.unliftio_0_2_4_0;
   })).override {
+    # Avoiding the deep-override here saves us from dealing with an infinite
+    # recursion, because ansi-terminal is a dependency of the test suite of
+    # some dependencies of ansi-terminal.
     ansi-terminal = self.ansi-terminal_0_7_1_1;
   };
-
-  cabal2nix = super.cabal2nix.overrideScope (self: super: { hackage-db = self.hackage-db_2_0; hpack = self.hpack_0_27_0; });
+  cabal2nix = super.cabal2nix.overrideScope (self: super: {
+    aeson = self.aeson_1_2_4_0;
+    hackage-db = self.hackage-db_2_0;
+    hpack = self.hpack_0_27_0;
+  });
 
 }
