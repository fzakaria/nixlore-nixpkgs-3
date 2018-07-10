From: "Matthew Bauer" <matthew.bauer@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] haskell: fix rts case
Date: Tue, 10 Jul 2018 19:16:06 +0000
Message-ID: <43300.patch.563b9e075496@nixpkgs.nixlore.dev>
In-Reply-To: <43300@nixpkgs.nixlore.dev>
References: <43300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43300/commits/563b9e0754965d1dac00e8775acb5eefaed85673
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/default.nix b/pkgs/development/haskell-modules/default.nix
index 7ac455958f55..bdc247804843 100644
--- a/pkgs/development/haskell-modules/default.nix
+++ b/pkgs/development/haskell-modules/default.nix
@@ -26,13 +26,19 @@ let
   # referencing GHC itself.
   mkCoreLib = ghc: pkg: rec {
     inherit (builtins.parseDrvName pkg) name;
-    value = pkgs.runCommand pkg {} ''
+    value = pkgs.runCommand pkg (lib.optionalAttrs (name == "base") {
+      propagatedBuildInputs = [ self.rts ];
+    }) ''
       install -D ${ghc}/lib/${ghc.name}/package.conf.d/${pkg}.conf \
                  $out/lib/${ghc.name}/package.conf.d/${pkg}.conf
       cp -r ${ghc}/lib/${ghc.name}/${pkg} $out/lib/${ghc.name}
+      ${lib.optionalString (name == "rts")
+            "cp -r ${ghc}/lib/${ghc.name}/include $out/lib/${ghc.name}"}
       for conf in $out/lib/${ghc.name}/package.conf.d/*.conf; do
         substituteInPlace $conf --replace ${ghc} $out
       done
+
+      eval fixupPhase
     '';
   }; in builtins.listToAttrs (map (mkCoreLib ghc) (super.ghc.libraries or []));
 
