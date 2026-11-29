From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] vips: enable tests
Date: Sun, 29 Nov 2026 16:23:45 +0000
Message-ID: <595108.patch.282571f7aba6@nixpkgs.nixlore.dev>
In-Reply-To: <595108@nixpkgs.nixlore.dev>
References: <595108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595108/commits/282571f7aba622916f12dd159468928993f8b94a
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The file with a unicode name that made the hash differ on Darwin was
removed upstream in 8.10.
---
 pkgs/by-name/vi/vips/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/vi/vips/package.nix b/pkgs/by-name/vi/vips/package.nix
index 848766066dfb..6c56059b1fe7 100644
--- a/pkgs/by-name/vi/vips/package.nix
+++ b/pkgs/by-name/vi/vips/package.nix
@@ -50,6 +50,9 @@
     && !stdenv.hostPlatform.isFreeBSD
     && !(stdenv.hostPlatform.isRiscV && stdenv.hostPlatform.isLinux),
 
+  # Check inputs
+  bc,
+
   # passthru
   testers,
   nix-update-script,
@@ -75,12 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "libvips";
     repo = "libvips";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GyaJIJbl7QZZhrl90hsiBJEjNdJtvHLNJO50mEo+tMo=";
-    # Remove unicode file names which leads to different checksums on HFS+
-    # vs. other filesystems because of unicode normalisation.
-    postFetch = ''
-      rm -r $out/test/test-suite/images/
-    '';
+    hash = "sha256-MewSnGtSq1WLfosLmZuaPaVgxe3cvpbLbj5ULmP1K9M=";
   };
 
   postPatch = ''
@@ -151,6 +149,9 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional withDevDoc (lib.mesonBool "docs" true)
   ++ lib.optional (imagemagick == null) (lib.mesonEnable "magick" false);
 
+  doCheck = true;
+  nativeCheckInputs = [ bc ];
+
   postFixup = ''
     moveToOutput "share/doc" "$devdoc"
   '';
