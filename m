From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dhall-nix: Fix build
Date: Sat, 07 Mar 2020 13:17:52 +0000
Message-ID: <81970.patch.680f15a5446e@nixpkgs.nixlore.dev>
In-Reply-To: <81970@nixpkgs.nixlore.dev>
References: <81970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81970/commits/680f15a5446e4612aebd5a2f5249def359f621c5
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix  | 21 +++++++------------
 .../configuration-hackage2nix.yaml            |  1 -
 .../haskell-modules/hackage-packages.nix      |  2 --
 3 files changed, 8 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index e14243258882..8619d4b91ace 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1051,22 +1051,14 @@ self: super: {
   # `removeTrailingWhitespace` is buggy in earlier versions.
   # This will probably be able to be removed when we update to LTS-15.
   dhall_1_29_0 =
-    dontCheck (super.dhall_1_29_0.override {
+    dontCheck (super.dhall_1_29_0.overrideScope (self: super: {
       prettyprinter = self.prettyprinter_1_6_0;
-      prettyprinter-ansi-terminal =
-        self.prettyprinter-ansi-terminal.override {
-          prettyprinter = self.prettyprinter_1_6_0;
-        };
-    });
+    }));
   dhall-bash_1_0_27 = super.dhall-bash_1_0_27.override { dhall = self.dhall_1_29_0; };
-  dhall-json_1_6_1 = super.dhall-json_1_6_1.override {
+  dhall-json_1_6_1 = super.dhall-json_1_6_1.overrideScope (self: super: {
     dhall = self.dhall_1_29_0;
     prettyprinter = self.prettyprinter_1_6_0;
-    prettyprinter-ansi-terminal =
-      self.prettyprinter-ansi-terminal.override {
-        prettyprinter = self.prettyprinter_1_6_0;
-      };
-  };
+  });
 
   # Tests for dhall access the network.
   dhall_1_27_0 = dontCheck super.dhall_1_27_0;
@@ -1080,7 +1072,10 @@ self: super: {
 
   dhall-nix =
     generateOptparseApplicativeCompletion "dhall-to-nix" (
-      super.dhall-nix
+      (super.dhall-nix.overrideScope (self: super: {
+        dhall = self.dhall_1_29_0;
+        prettyprinter = self.prettyprinter_1_6_0;
+      }))
   );
 
   # https://github.com/haskell-hvr/netrc/pull/2#issuecomment-469526558
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index db3201eaf97c..bb95aa47f35a 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -4225,7 +4225,6 @@ broken-packages:
   - dhall-check
   - dhall-fly
   - dhall-lsp-server
-  - dhall-nix
   - dhall-to-cabal
   - dhall-yaml
   - dhcp-lease-parser
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 6bbd94a555d5..1fcf5cbc7a7a 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -69886,8 +69886,6 @@ self: {
        ];
        description = "Dhall to Nix compiler";
        license = stdenv.lib.licenses.bsd3;
-       hydraPlatforms = stdenv.lib.platforms.none;
-       broken = true;
      }) {};
 
   "dhall-text" = callPackage
