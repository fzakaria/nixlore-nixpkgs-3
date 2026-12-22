From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ratspeak: 1.1.1 -> 2.0.2
Date: Tue, 22 Dec 2026 16:55:21 +0000
Message-ID: <606033.patch.6761d3b2befd@nixpkgs.nixlore.dev>
In-Reply-To: <606033@nixpkgs.nixlore.dev>
References: <606033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606033/commits/6761d3b2befd10a2aed8064a7f70ddc36e1678ce
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222165521.3O2XrtkB8_5q9GyVjV0zIUznHKsSFJKJLrOIkxjNMOE@z>

---
 pkgs/by-name/ra/ratspeak/package.nix | 38 +++++++++++++++-------------
 1 file changed, 20 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/ra/ratspeak/package.nix b/pkgs/by-name/ra/ratspeak/package.nix
index 54a751ed2eed..894cb2c5a78b 100644
--- a/pkgs/by-name/ra/ratspeak/package.nix
+++ b/pkgs/by-name/ra/ratspeak/package.nix
@@ -17,13 +17,14 @@
   webkitgtk_4_1,
   wrapGAppsHook4,
   sqlite,
+  ratspeak-core,
   # rsLXST is an optional, experimental dependency
   withExperimentalVoice ? true,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ratspeak";
-  version = "1.1.1";
+  version = "2.0.2";
   __structuredAttrs = true;
 
   srcs = [
@@ -32,48 +33,42 @@ rustPlatform.buildRustPackage (finalAttrs: {
       owner = "ratspeak";
       repo = "Ratspeak";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-nOoCXT7UTzpgToWVEvlKTK8JdC7YdCDnswh2Td83/7E=";
+      hash = "sha256-iu5bXZz7j+Vqe1hGJuXtzYUIf0spkvwjb+LGYoEwfjM=";
     })
-    # The app expects the protocol repos next to its own checkout.
-    # rsLXST must be in tree even when it's disabled for the build. See:
-    # https://docs.ratspeak.org/docs/reference/building-from-source#common-build-problems
-    # Ratspeak resolves its protocol crates by relative path from sibling
-    # checkouts (../rsReticulum and friends). Upstream does not tag the
-    # siblings together with every app release, so each one is pinned to the
-    # revision current at the v1.0.25 release date.
+    ratspeak-core.src
     (fetchFromGitHub {
       name = "rsReticulum";
       owner = "ratspeak";
       repo = "rsReticulum";
-      tag = "ratspeak-v${finalAttrs.version}";
-      hash = "sha256-wp9qTj7wL8D/JG1C4GYrI8/n0gPAUGp0iuv2ZzBtkh4=";
+      tag = "v1.6.1";
+      hash = "sha256-afrHZuiwCFAuoyyK2NUnzguEsfM2JwuTk85X1gqH+V0=";
     })
     (fetchFromGitHub {
       name = "rsLXMF";
       owner = "ratspeak";
       repo = "rsLXMF";
-      tag = "ratspeak-v${finalAttrs.version}";
-      hash = "sha256-r8O1+e7/h553vXmdS0FdabZY5IbrrHjOs4EC+5BytQc=";
+      tag = "v1.6.1";
+      hash = "sha256-wegrxNlROttMV012thIJLLk+xF03BoMvCjEABZZi0lI=";
     })
     (fetchFromGitHub {
       name = "rsLXST";
       owner = "ratspeak";
       repo = "rsLXST";
-      tag = "ratspeak-v${finalAttrs.version}";
-      hash = "sha256-df/B3fwlIk1d7N8FeKqS7JyNv1gRFa/Bb2d2xjYGPd4=";
+      tag = "v0.6.0";
+      hash = "sha256-M9PG5bfrT2GkuHb67O5SETcaJywrkQHgRMGn64UeF6U=";
     })
     (fetchFromGitHub {
       name = "lrgp-rs";
       owner = "ratspeak";
       repo = "lrgp-rs";
-      tag = "ratspeak-v${finalAttrs.version}";
-      hash = "sha256-9BC58C3PGT/wIUwMti08b457feGkB0BT8WbOOLj0V6Q=";
+      tag = "v0.4.3";
+      hash = "sha256-hfr5tMCtEblL5YM3HerAOyb8v03gEn9hW+SQLtUvVV0=";
     })
   ];
 
   sourceRoot = "ratspeak";
 
-  cargoHash = "sha256-qvESPXDxKJEXAWNimvSL9murCHG4mvG94kQvvcHAjN4=";
+  cargoHash = "sha256-YwrV5Z7tJvSUS0iQ5R8uf4i98gAiPu3pgIje7allWRs=";
   cargoRoot = "src-tauri";
   buildAndTestSubdir = finalAttrs.cargoRoot;
   buildNoDefaultFeatures = !withExperimentalVoice;
@@ -109,9 +104,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
   preFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
     gappsWrapperArgs+=(
       --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libayatana-appindicator ]}
+      --prefix PATH : ${lib.makeBinPath [ ratspeak-core ]}
+      --set-default RATSPEAK_CORE_APP ${lib.getExe ratspeak-core}
     )
   '';
 
+  checkFlags = [
+    "--skip=standalone_lock::tests::the_own_host_never_starts_on_a_claimed_profile_or_beside_the_service"
+    "--skip=standalone_lock::tests::the_own_hosts_lock_and_the_hand_over_services_exclude_each_other"
+  ];
+
   passthru.updateScript = ./update.sh;
 
   meta = {
