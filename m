From: "(cdep)illabout" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] haskell.packages.ghc882.policeman: fix up ansi-terminal dep
Date: Tue, 11 Feb 2020 02:58:46 +0000
Message-ID: <79789.patch.a90f5915b106@nixpkgs.nixlore.dev>
In-Reply-To: <79789@nixpkgs.nixlore.dev>
References: <79789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79789/commits/a90f5915b106cb1645d1eadd91c99a9b3cd70ab5
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-8.8.x.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.8.x.nix
index d492c69db4dc..89b2e0b69c85 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-8.8.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-8.8.x.nix
@@ -145,7 +145,10 @@ self: super: {
   haskell-src = markBrokenVersion "1.0.3.0" super.haskell-src;
 
   # The LTS-14.x version of the dependencies are too old.
-  policeman = super.policeman.overrideScope (self: super: { ansi-terminal = self.ansi-terminal_0_10_2; relude = self.relude_0_6_0_0; });
+  policeman = super.policeman.overrideScope (self: super: {
+    ansi-terminal = self.ansi-terminal_0_10_3;
+    relude = self.relude_0_6_0_0;
+  });
 
   # https://github.com/kowainik/relude/issues/241
   relude_0_6_0_0 = dontCheck super.relude_0_6_0_0;
