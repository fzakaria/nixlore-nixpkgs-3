From: "qbisicwate" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/27] basix, ufcx: enable strictDeps and __structuredAttrs
Date: Tue, 22 Dec 2026 14:24:38 +0000
Message-ID: <605994.patch.ce4598261ad4@nixpkgs.nixlore.dev>
In-Reply-To: <605994@nixpkgs.nixlore.dev>
References: <605994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605994/commits/ce4598261ad4a6a5d701e67810cec9bbac2403bc
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/basix/package.nix | 3 +++
 pkgs/by-name/uf/ufcx/package.nix  | 3 +++
 2 files changed, 6 insertions(+)

diff --git a/pkgs/by-name/ba/basix/package.nix b/pkgs/by-name/ba/basix/package.nix
index 72bf2c09471f..d9d327a2ee52 100644
--- a/pkgs/by-name/ba/basix/package.nix
+++ b/pkgs/by-name/ba/basix/package.nix
@@ -20,6 +20,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Fu3XyoUllNIhI1ppgWgtyAk1k3JHYfxYOryjs9Xg6eg=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     pkg-config
diff --git a/pkgs/by-name/uf/ufcx/package.nix b/pkgs/by-name/uf/ufcx/package.nix
index db7a6295b3fc..325389300fb4 100644
--- a/pkgs/by-name/uf/ufcx/package.nix
+++ b/pkgs/by-name/uf/ufcx/package.nix
@@ -17,6 +17,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-XbDuhOvYySShHUcORQH9RorJ77ZuMZDaMdr4hPrJciI=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
   ];
