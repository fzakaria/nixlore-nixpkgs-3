From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gnome-panel: fix build against libical 4.0.0
Date: Tue, 22 Dec 2026 20:06:16 +0000
Message-ID: <606100.patch.9adf2e1ca8ff@nixpkgs.nixlore.dev>
In-Reply-To: <606100@nixpkgs.nixlore.dev>
References: <606100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606100/commits/9adf2e1ca8ff1f6d7d9382bb903a49948bf30104
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnome-panel/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/gn/gnome-panel/package.nix b/pkgs/by-name/gn/gnome-panel/package.nix
index 46e2e9699863..0913a437b60d 100644
--- a/pkgs/by-name/gn/gnome-panel/package.nix
+++ b/pkgs/by-name/gn/gnome-panel/package.nix
@@ -1,6 +1,7 @@
 {
   stdenv,
   lib,
+  fetchpatch,
   fetchurl,
   autoreconfHook,
   dconf,
@@ -43,6 +44,14 @@ stdenv.mkDerivation (finalAttrs: {
     # instead of gnome-panel’s libdir so that the NixOS module can make gnome-panel
     # load modules from other packages as well.
     ./modulesdir-env-var.patch
+
+    # Fix build against libical >= 4.0.0
+    # https://gitlab.gnome.org/GNOME/gnome-panel/-/merge_requests/85
+    (fetchpatch {
+      name = "libcal-4.0.0-compat";
+      url = "https://gitlab.gnome.org/GNOME/gnome-panel/-/commit/d2839e19ea481ae085996f0ed9358f065a1a9459.patch";
+      hash = "sha256-PLssmlmQDnA6U3tDv1y2FthcjMQtMtPCDS8yNlFnvsc=";
+    })
   ];
 
   preFixup = ''
