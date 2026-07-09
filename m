From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] taffybar: migrate to by-name
Date: Thu, 09 Jul 2026 20:49:59 +0000
Message-ID: <540104.patch.c23e38024473@nixpkgs.nixlore.dev>
In-Reply-To: <540104@nixpkgs.nixlore.dev>
References: <540104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540104/commits/c23e38024473dd64d0ccf8395bf05688cb32e460
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/taffybar/default.nix      | 41 -------------------
 pkgs/by-name/ta/taffybar/package.nix          | 41 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 41 insertions(+), 43 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/taffybar/default.nix
 create mode 100644 pkgs/by-name/ta/taffybar/package.nix

diff --git a/pkgs/applications/window-managers/taffybar/default.nix b/pkgs/applications/window-managers/taffybar/default.nix
deleted file mode 100644
index d1e8b1fdc3da..000000000000
--- a/pkgs/applications/window-managers/taffybar/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  stdenv,
-  haskellPackages,
-  ghcWithPackages ? haskellPackages.ghcWithPackages,
-  taffybar-unwrapped ? haskellPackages.taffybar,
-  makeWrapper,
-  packages ? (x: [ ]),
-}:
-
-let
-  taffybarEnv = ghcWithPackages (
-    self:
-    [
-      self.taffybar
-    ]
-    ++ packages self
-  );
-in
-stdenv.mkDerivation {
-  pname = "taffybar-with-packages";
-  inherit (taffybar-unwrapped) version;
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  buildCommand = ''
-    mkdir -p $out/bin
-    makeWrapper ${taffybarEnv}/bin/taffybar $out/bin/taffybar \
-      --set NIX_GHC "${taffybarEnv}/bin/ghc"
-  '';
-
-  # Trivial derivation
-  preferLocalBuild = true;
-  allowSubstitutes = false;
-
-  # For hacking purposes
-  passthru.env = taffybarEnv;
-  buildInputs = [ taffybarEnv ];
-  shellHook = "eval $(egrep ^export ${taffybarEnv}/bin/ghc)";
-
-  inherit (taffybar-unwrapped) meta;
-}
diff --git a/pkgs/by-name/ta/taffybar/package.nix b/pkgs/by-name/ta/taffybar/package.nix
new file mode 100644
index 000000000000..d1e8b1fdc3da
--- /dev/null
+++ b/pkgs/by-name/ta/taffybar/package.nix
@@ -0,0 +1,41 @@
+{
+  stdenv,
+  haskellPackages,
+  ghcWithPackages ? haskellPackages.ghcWithPackages,
+  taffybar-unwrapped ? haskellPackages.taffybar,
+  makeWrapper,
+  packages ? (x: [ ]),
+}:
+
+let
+  taffybarEnv = ghcWithPackages (
+    self:
+    [
+      self.taffybar
+    ]
+    ++ packages self
+  );
+in
+stdenv.mkDerivation {
+  pname = "taffybar-with-packages";
+  inherit (taffybar-unwrapped) version;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  buildCommand = ''
+    mkdir -p $out/bin
+    makeWrapper ${taffybarEnv}/bin/taffybar $out/bin/taffybar \
+      --set NIX_GHC "${taffybarEnv}/bin/ghc"
+  '';
+
+  # Trivial derivation
+  preferLocalBuild = true;
+  allowSubstitutes = false;
+
+  # For hacking purposes
+  passthru.env = taffybarEnv;
+  buildInputs = [ taffybarEnv ];
+  shellHook = "eval $(egrep ^export ${taffybarEnv}/bin/ghc)";
+
+  inherit (taffybar-unwrapped) meta;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e33be676884c..0ca63694a168 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8340,8 +8340,6 @@ with pkgs;
 
   synergyWithoutGUI = synergy.override { withGUI = false; };
 
-  taffybar = callPackage ../applications/window-managers/taffybar { };
-
   telegram-desktop =
     kdePackages.callPackage ../applications/networking/instant-messengers/telegram/telegram-desktop
       { };
