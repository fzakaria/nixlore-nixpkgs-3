From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matterhorn: migrate wrapper to by-name
Date: Sat, 26 Dec 2026 15:15:49 +0000
Message-ID: <607670.patch.3b4a785149ac@nixpkgs.nixlore.dev>
In-Reply-To: <607670@nixpkgs.nixlore.dev>
References: <607670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607670/commits/3b4a785149ac0ec53a14d419521320ee90a79fa0
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matterhorn/package.nix | 10 ++++++++++
 pkgs/top-level/all-packages.nix        |  5 -----
 2 files changed, 10 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/ma/matterhorn/package.nix

diff --git a/pkgs/by-name/ma/matterhorn/package.nix b/pkgs/by-name/ma/matterhorn/package.nix
new file mode 100644
index 000000000000..9a25d80105a2
--- /dev/null
+++ b/pkgs/by-name/ma/matterhorn/package.nix
@@ -0,0 +1,10 @@
+{
+  stdenv,
+  lib,
+  haskell,
+  haskellPackages,
+}:
+
+# TODO: Erroneous references to GHC on aarch64-darwin: https://github.com/NixOS/nixpkgs/issues/318013
+(if stdenv.hostPlatform.isDarwin then lib.id else haskell.lib.compose.justStaticExecutables)
+  haskellPackages.matterhorn
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2513ea78bce9..171f53204a5d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5570,11 +5570,6 @@ with pkgs;
     asciidoc = asciidoc-full;
   };
 
-  matterhorn =
-    # TODO: Erroneous references to GHC on aarch64-darwin: https://github.com/NixOS/nixpkgs/issues/318013
-    (if stdenv.hostPlatform.isDarwin then lib.id else haskell.lib.compose.justStaticExecutables)
-      haskellPackages.matterhorn;
-
   inherit
     ({
       mbedtls_4 = callPackage ../by-name/mb/mbedtls/4.nix { };
