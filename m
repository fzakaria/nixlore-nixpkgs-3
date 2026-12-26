From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] lact: fix commit in version info
Date: Sat, 26 Dec 2026 20:31:54 +0000
Message-ID: <607759.patch.1782f87cad1b@nixpkgs.nixlore.dev>
In-Reply-To: <607759@nixpkgs.nixlore.dev>
References: <607759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607759/commits/1782f87cad1b5e21528cb37368bc586fbebf7ab8
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lact/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/la/lact/package.nix b/pkgs/by-name/la/lact/package.nix
index ff7984986147..361bfb9a5f2d 100644
--- a/pkgs/by-name/la/lact/package.nix
+++ b/pkgs/by-name/la/lact/package.nix
@@ -32,7 +32,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "ilya-zlobintsev";
     repo = "LACT";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-e5imWq5+LOySCLAQRNkL6cMznAlaXv24vZuzG8giS7s=";
+    hash = "sha256-7IPOGWOiiuzj03HikJggxHMzrJxWXK9ZtHT6pGbuGM0=";
+
+    postCheckout = ''
+      git -C "$out" rev-parse HEAD > "$out/COMMIT"
+    '';
   };
 
   cargoHash = "sha256-KKMWUoJ3QJxwdRm65pj5VyhX9WLe5up1OxFYhmRsgZc=";
@@ -57,6 +61,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     fuse3
   ];
 
+  preBuild = ''
+    export VERGEN_GIT_SHA=$(cat COMMIT)
+  '';
+
   checkFlags = [
     # Requires /dev/fuse, which is unavailable in the Nix build sandbox.
     "--skip=tests::apply_settings"
