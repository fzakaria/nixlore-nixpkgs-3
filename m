From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/52] haskellPackages.construct: Fix build
Date: Tue, 11 Feb 2020 11:36:25 +0000
Message-ID: <79819.patch.b35908068848@nixpkgs.nixlore.dev>
In-Reply-To: <79819@nixpkgs.nixlore.dev>
References: <79819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79819/commits/b35908068848009062b2b1abca7cc3752b7271d5
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 35aba7e8fa6b..83555d252f4b 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1470,4 +1470,10 @@ self: super: {
   # Unnecessary upper bound on vector <0.12.1
   bitwise-enum = doJailbreak super.bitwise-enum;
 
+  # Needs more recent versions of those libraries
+  construct = super.construct.overrideScope (self: super: {
+    incremental-parser = self.incremental-parser_0_4;
+    monoid-subclasses = self.monoid-subclasses_1_0_1;
+  });
+
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
