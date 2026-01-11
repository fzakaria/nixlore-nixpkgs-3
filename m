From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] c-blosc2: 3.5.0 -> 3.7.0
Date: Sun, 11 Jan 2026 05:17:49 +0000
Message-ID: <478929.patch.c33745eee6d2@nixpkgs.nixlore.dev>
In-Reply-To: <478929@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929/commits/c33745eee6d2b8a221f8a83d040f1d9be525be81
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/c-/c-blosc2/package.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/c-/c-blosc2/package.nix b/pkgs/by-name/c-/c-blosc2/package.nix
index b96a15785e36..e74a474ec529 100644
--- a/pkgs/by-name/c-/c-blosc2/package.nix
+++ b/pkgs/by-name/c-/c-blosc2/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "c-blosc2";
-  version = "3.5.0";
+  version = "3.7.0";
 
   src = fetchFromGitHub {
     owner = "Blosc";
     repo = "c-blosc2";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-Q4HGkPdf1xqIVduaFLXlE5z86gD1OisVYJVdz2huhck=";
+    sha256 = "sha256-nNwCWOgE+W/RQ+ms/Ov6EQp7DnZXlnYOHJZZWizzWew=";
   };
 
   # https://github.com/NixOS/nixpkgs/issues/144170
@@ -57,15 +57,13 @@ stdenv.mkDerivation (finalAttrs: {
   # possibly https://github.com/Blosc/c-blosc2/issues/432
   enableParallelChecking = false;
 
-  # FIXME: This syntax was added to avoid unncessary rebuilds
-  # Can use `lib.optionals` instead, during next bump of c-blosc2
-  ${if (zfp.passthru.bitStreamWordSize != 64) then "disabledTests" else null} = [
+  nativeCheckInputs = [
+    ctestCheckHook
+  ];
+  disabledTests = lib.optionals (zfp.passthru.bitStreamWordSize != 64) [
     # This test only supports the default 64-bit bitstream word of zfp
     "test_plugin_test_zfp_rate_getitem_cells"
   ];
-  ${if (zfp.passthru.bitStreamWordSize != 64) then "nativeCheckInputs" else null} = [
-    ctestCheckHook
-  ];
 
   passthru.tests = {
     pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
