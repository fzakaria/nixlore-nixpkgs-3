From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] patsh: enable strictDeps, structuredAttrs, modernize
Date: Mon, 21 Dec 2026 06:13:22 +0000
Message-ID: <605356.patch.b61924f0e6b2@nixpkgs.nixlore.dev>
In-Reply-To: <605356@nixpkgs.nixlore.dev>
References: <605356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605356/commits/b61924f0e6b2d381d6477a9e6f841625d0074bdd
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also give the test input a more specific name, it makes it easier
to see what it belongs to.
---
 pkgs/by-name/pa/patsh/package.nix | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/pa/patsh/package.nix b/pkgs/by-name/pa/patsh/package.nix
index 0490ecdf4acd..815962e496a7 100644
--- a/pkgs/by-name/pa/patsh/package.nix
+++ b/pkgs/by-name/pa/patsh/package.nix
@@ -10,11 +10,17 @@
 let
   # copied from flake.nix
   # tests require extra setup with nix
-  custom = runCommand "custom" { } ''
-    mkdir -p $out/bin
-    touch $out/bin/{'foo$','foo"`'}
-    chmod +x $out/bin/{'foo$','foo"`'}
-  '';
+  custom =
+    runCommand "patsh-custom-check-input"
+      {
+        strictDeps = true;
+        __structuredAttrs = true;
+      }
+      ''
+        mkdir -p $out/bin
+        touch $out/bin/{'foo$','foo"`'}
+        chmod +x $out/bin/{'foo$','foo"`'}
+      '';
 in
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -24,8 +30,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   src = fetchFromGitHub {
     owner = "nix-community";
     repo = "patsh";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-d2Br4RAlKO7Bpse8sFbIDCIYd2fYvby0ar9oIbQS2jc=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-d2Br4RAlKO7Bpse8sFbIDCIYd2fYvby0ar9oIbQS2jc=";
   };
 
   cargoHash = "sha256-wJDWJFutOvAVou4IpAunrHnUgYmodDliqrmPUai8pVo=";
@@ -42,6 +48,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     done
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Command-line tool for patching shell scripts inspired by resholve";
     mainProgram = "patsh";
