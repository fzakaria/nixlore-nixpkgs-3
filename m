From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fish: 4.9.3 -> 4.10.0
Date: Mon, 21 Dec 2026 18:25:25 +0000
Message-ID: <605637.patch.4abd31610a21@nixpkgs.nixlore.dev>
In-Reply-To: <605637@nixpkgs.nixlore.dev>
References: <605637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605637/commits/4abd31610a21b305112cb03ae5844f10fb0cc8d9
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fish-shell/fish-shell/compare/4.9.3...4.10.0

Changelog: https://github.com/fish-shell/fish-shell/releases/tag/4.10.0

Assisted-By: OpenAI GPT-6.2 Sol medium in pi/1.10.0
---
 pkgs/by-name/fi/fish/package.nix | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/fi/fish/package.nix b/pkgs/by-name/fi/fish/package.nix
index b50da6f5ca99..271279de203f 100644
--- a/pkgs/by-name/fi/fish/package.nix
+++ b/pkgs/by-name/fi/fish/package.nix
@@ -151,13 +151,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "fish";
-  version = "4.9.3";
+  version = "4.10.0";
 
   src = fetchFromGitHub {
     owner = "fish-shell";
     repo = "fish-shell";
     tag = finalAttrs.version;
-    hash = "sha256-/q+w18Akm1VUAI1bM1lHud8QPNkpz2xCUh/7+ot44Gk=";
+    hash = "sha256-26AMK8v+Bho8Ec+LYKEJ9rtbpoPQt8hxQH4B2V8mteA=";
   };
 
   env = {
@@ -170,7 +170,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src patches;
-    hash = "sha256-vINXoQKol3rY2WDlU01eLzuzxnTx2w3tAfKSg7tRSGI=";
+    hash = "sha256-WkzvzkZ5FcxbXwu8vyoTvDT+Kh/s1PKml5uswQ04rKk=";
   };
 
   patches = [
@@ -193,19 +193,16 @@ stdenv.mkDerivation (finalAttrs: {
     # these tests fail, likely due to dumb terminal issues, but setting a TERM
     # doesn't help. Skipping them.
     ./skip-sgr-tests.patch
-
-    # fix build with cmake 4.5.0
-    # FIXME: remove with next update
-    (fetchpatch {
-      url = "https://github.com/fish-shell/fish-shell/commit/95dccbe55eefe73e526563296beded4a8407b8a8.diff";
-      hash = "sha256-iJPTdruRzoq222ILFqhftlQLjgmMP891ys6exiYX/qc=";
-    })
   ];
 
   # Fix FHS paths in tests
   postPatch = ''
     substituteInPlace src/highlight/highlight.rs \
-      --replace-fail '/usr/bin/e' '${coreutils}/bin/e'
+      --replace-fail '/usr/bin/e' '${coreutils}/bin/e' \
+      --replace-fail '"/bin/cat"' '"${coreutils}/bin/cat"' \
+      --replace-fail 'let local_mode = EnvSetMode::new_at_early_startup(EnvMode::LOCAL);' \
+                     'let local_mode = EnvSetMode::new_at_early_startup(EnvMode::LOCAL);
+                vars.set_one(L!("PATH"), local_mode, L!("${coreutils}/bin").to_owned());'
 
     substituteInPlace src/highlight/file_tester.rs \
       --replace-fail '/usr' '/'
