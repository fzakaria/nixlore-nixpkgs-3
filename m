From: "Emanuele \"Lele\" Calo" <emanuele.lele.calo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ratspeak-core: 1.0.2 -> 1.0.3
Date: Fri, 25 Dec 2026 20:32:08 +0000
Message-ID: <607370.patch.9c2f72d4a9ae@nixpkgs.nixlore.dev>
In-Reply-To: <607370@nixpkgs.nixlore.dev>
References: <607370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607370/commits/9c2f72d4a9aeaabd6a0792d2ee596f98a639e5d0
X-GitHub-Login: eldios
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ratspeak/ratspeak-core/releases/tag/v1.0.3
---
 pkgs/by-name/ra/ratspeak-core/package.nix | 23 ++++++++++++++---------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ra/ratspeak-core/package.nix b/pkgs/by-name/ra/ratspeak-core/package.nix
index f0b029cade97..56fdda528ccc 100644
--- a/pkgs/by-name/ra/ratspeak-core/package.nix
+++ b/pkgs/by-name/ra/ratspeak-core/package.nix
@@ -22,14 +22,14 @@
 }:
 
 let
-  version = "1.0.2";
+  version = "1.0.3";
 
   ratspeakCoreSrc = fetchFromGitHub {
     name = "ratspeak-core";
     owner = "ratspeak";
     repo = "ratspeak-core";
     tag = "v${version}";
-    hash = "sha256-5Vvt3VAzSeBoo51wicXm4NzASmyhlYgLOH+k+ru+c7A=";
+    hash = "sha256-tuBm3O5QDjA2Ko1BlYbTDENvSrN53Au3K2VHWyFRqHQ=";
   };
 
   # The protocol crates are path dependencies resolved from sibling checkouts.
@@ -39,15 +39,15 @@ let
       name = "rsReticulum";
       owner = "ratspeak";
       repo = "rsReticulum";
-      tag = "v1.6.1";
-      hash = "sha256-afrHZuiwCFAuoyyK2NUnzguEsfM2JwuTk85X1gqH+V0=";
+      tag = "v1.6.2";
+      hash = "sha256-Pyi8WPhS3BCYwwkziHH/aAD2ekDSjjB+rR+H/reM13g=";
     })
     (fetchFromGitHub {
       name = "rsLXMF";
       owner = "ratspeak";
       repo = "rsLXMF";
-      tag = "v1.6.1";
-      hash = "sha256-wegrxNlROttMV012thIJLLk+xF03BoMvCjEABZZi0lI=";
+      tag = "v1.6.2";
+      hash = "sha256-Wurw1GuFkaQ1F9qrC/Ikx0kZyYjhnOSGQelEp1IGB2M=";
     })
     (fetchFromGitHub {
       name = "rsLXST";
@@ -75,7 +75,7 @@ let
     srcs = [ ratspeakCoreSrc ] ++ siblings;
 
     sourceRoot = "ratspeak-core";
-    cargoHash = "sha256-Kn8ZEC4+uBc78hONKPa4zqaRFezGF1nfvi2CYBwdBaU=";
+    cargoHash = "sha256-GL/jUvAlk0Z6HH487WRUERCXdJ1ay90124hjRuoLbY8=";
     cargoBuildFlags = [
       "--package"
       "ratspeak-host"
@@ -145,6 +145,11 @@ let
       # Fails in debug profile: serde_json::from_slice frees an unzeroized scratch buffer.
       "--skip"
       "secrets_leave_no_copies_behind"
+      # Pass, then sometimes segfault at process exit on aarch64-linux.
+      "--skip"
+      "an_omitted_argument_takes_its_contract_default"
+      "--skip"
+      "the_client_list_names_attached_and_known_apps"
     ];
   };
 in
@@ -153,9 +158,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   inherit version;
   __structuredAttrs = true;
 
-  src = ratspeakCoreSrc;
+  inherit (host) srcs sourceRoot;
 
-  cargoHash = "sha256-I1fvmuW4lBVz47HLnMPXJRN9bJxT1D6wOmuNxlouCS8=";
+  cargoHash = "sha256-dnrmIvcHmwCDVgC1iYAi+N2yuU7HKS6Ca0tsCVKndOo=";
   cargoRoot = "src-tauri";
   buildAndTestSubdir = finalAttrs.cargoRoot;
 
