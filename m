From: "Vladislav Grechannik" <vgrechannik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] darktable: fix darwin build
Date: Mon, 21 Dec 2026 13:54:07 +0000
Message-ID: <605550.patch.459b3a0600de@nixpkgs.nixlore.dev>
In-Reply-To: <605550@nixpkgs.nixlore.dev>
References: <605550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605550/commits/459b3a0600deaab572f63274eca565f9e593384e
X-GitHub-Login: VlaDexa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/darktable/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/da/darktable/package.nix b/pkgs/by-name/da/darktable/package.nix
index 2f6dcdc1fabf..df46eb3aa91d 100644
--- a/pkgs/by-name/da/darktable/package.nix
+++ b/pkgs/by-name/da/darktable/package.nix
@@ -60,6 +60,8 @@
   libsepol,
   ocl-icd,
   # Darwin only
+  apple-sdk_15,
+  darwinMinVersionHook,
   gtk-mac-integration,
 
   versionCheckHook,
@@ -138,7 +140,11 @@ stdenv.mkDerivation (finalAttrs: {
     colord-gtk
     libsepol
   ]
-  ++ lib.optional stdenv.hostPlatform.isDarwin gtk-mac-integration
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    (darwinMinVersionHook "15.0")
+    apple-sdk_15
+    gtk-mac-integration
+  ]
   ++ lib.optional stdenv.cc.isClang llvmPackages.openmp;
 
   cmakeFlags = [
