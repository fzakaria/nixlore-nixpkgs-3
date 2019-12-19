From: "Keito Kajitani" <ijaketak@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskellPackages.dhall_1_28_0: depends on prettyprinter-1.5.1
Date: Thu, 19 Dec 2019 08:57:34 +0000
Message-ID: <75931.patch.669e9b5cea36@nixpkgs.nixlore.dev>
In-Reply-To: <75931@nixpkgs.nixlore.dev>
References: <75931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75931/commits/669e9b5cea3662a549aaa943ddb674d4a1fde5d9
X-GitHub-Login: ijaketak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/dhall-lang/dhall-haskell/commit/dedd5e0ea6fd12f87d887af3d2220eebc61ee8af
This raises the lower bound on prettyprinter to 1.5.1 since
`removeTrailingWhitespace` is buggy in earlier versions.
---
 .../haskell-modules/configuration-nix.nix          | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 472e4c66fc73..534cc07b69fe 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -692,4 +692,18 @@ self: super: builtins.intersectAttrs super {
       spagoWithoutChecks = dontCheck spagoWithoutHaddocks;
     in
     spagoWithoutChecks;
+
+  # https://github.com/dhall-lang/dhall-haskell/commit/dedd5e0ea6fd12f87d887af3d2220eebc61ee8af
+  # This raises the lower bound on prettyprinter to 1.5.1 since
+  # `removeTrailingWhitespace` is buggy in earlier versions.
+  dhall_1_28_0 =
+    let
+      prettyprinter-ansi-terminal = super.prettyprinter-ansi-terminal.override { prettyprinter = self.prettyprinter_1_5_1; };
+    in
+      super.dhall_1_28_0.override {
+        prettyprinter = self.prettyprinter_1_5_1;
+        prettyprinter-ansi-terminal = prettyprinter-ansi-terminal;
+      };
+  dhall-bash_1_0_25 = super.dhall-bash_1_0_25.override { dhall = self.dhall_1_28_0; };
+  dhall-json_1_6_0 = super.dhall-json_1_6_0.override { dhall = self.dhall_1_28_0; };
 }
