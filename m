From: "Mark Laws" <mdl@60hz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ginsu: add missing deps
Date: Sat, 12 Sep 2015 15:31:19 +0000
Message-ID: <9828.patch.b6636db0a106@nixpkgs.nixlore.dev>
In-Reply-To: <9828@nixpkgs.nixlore.dev>
References: <9828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9828/commits/b6636db0a106ed8e577000104d08f24e2a58ba90
X-GitHub-Login: drvink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix           | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index ea94ae8b35ad..ee8089f90638 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1014,4 +1014,14 @@ self: super: {
   # https://github.com/goldfirere/singletons/issues/122
   singletons = dontCheck super.singletons;
 
+  # cabal2nix doesn't pick up some of the dependencies.
+  ginsu = let
+    g = addBuildDepend super.ginsu pkgs.perl;
+    g' = overrideCabal g (drv: {
+      executableSystemDepends = (drv.executableSystemDepends or []) ++ [
+        pkgs.ncurses
+      ];
+    });
+  in g';
+
 }
