From: "Ricardson" <ricardsonwilliams@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] msedit: 2.0.0 -> 2.1.0
Date: Thu, 24 Dec 2026 14:48:40 +0000
Message-ID: <606944.patch.d42d1b108ed6@nixpkgs.nixlore.dev>
In-Reply-To: <606944@nixpkgs.nixlore.dev>
References: <606944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606944/commits/d42d1b108ed6eed50e149de163033ba4754d8fca
X-GitHub-Login: r1w1s1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ms/msedit/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ms/msedit/package.nix b/pkgs/by-name/ms/msedit/package.nix
index 1f7784aadabe..9c6afb0b1209 100644
--- a/pkgs/by-name/ms/msedit/package.nix
+++ b/pkgs/by-name/ms/msedit/package.nix
@@ -11,23 +11,26 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "msedit";
-  version = "2.0.0";
+  version = "2.1.0";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "edit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9HoK5i0IimujfTQxDplBNJRO7qmD/S+SnLLnR95RHiQ=";
+    hash = "sha256-WcwAdK3gHDlAdNUM01/u+G1blb7R7+epZ5KmWukrEHU=";
   };
 
-  cargoHash = "sha256-r7AR6Mf13UUeooPV5/8gyp7HvmOeSaOJNotWWqU10SQ=";
+  cargoHash = "sha256-I4z2TCulXxteL/8s/fRHkPPlA/5fZAlEusBrC2t9K78=";
+
+  # The arena should_panic doctest requires the debug-only borrow checks.
+  checkType = "debug";
 
   # Requires nightly features
   env = {
     RUSTC_BOOTSTRAP = 1;
   }
   // lib.optionalAttrs stdenv.hostPlatform.isLinux {
-    # https://github.com/microsoft/edit/releases/tag/v2.0.0
+    # https://github.com/microsoft/edit/releases/tag/v2.1.0
     # see section 'Additional notes to Building & Packaging
     EDIT_CFG_ICUUC_SONAME = "${lib.getLib icu76}/lib/libicuuc.so.76";
     EDIT_CFG_ICUI18N_SONAME = "${lib.getLib icu76}/lib/libicui18n.so.76";
