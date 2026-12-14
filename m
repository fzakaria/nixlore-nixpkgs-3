From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gupnp_1_6: fix unpatched python3 shebang
Date: Mon, 14 Dec 2026 21:46:08 +0000
Message-ID: <602506.patch.06701880d547@nixpkgs.nixlore.dev>
In-Reply-To: <602506@nixpkgs.nixlore.dev>
References: <602506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602506/commits/06701880d547d1f9f7915b89c0004ab9e011f052
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/gupnp_1_6/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/gu/gupnp_1_6/package.nix b/pkgs/by-name/gu/gupnp_1_6/package.nix
index ce2e9d89321e..ee89d481590c 100644
--- a/pkgs/by-name/gu/gupnp_1_6/package.nix
+++ b/pkgs/by-name/gu/gupnp_1_6/package.nix
@@ -13,6 +13,7 @@
   libsoup_3,
   libxml2,
   gnome,
+  python3,
   testers,
 }:
 
@@ -44,6 +45,10 @@ stdenv.mkDerivation (finalAttrs: {
     gi-docgen
   ];
 
+  buildInputs = [
+    python3 # for gupnp-binding-tool-1.6 shebang
+  ];
+
   propagatedBuildInputs = [
     glib
     gssdp_1_6
