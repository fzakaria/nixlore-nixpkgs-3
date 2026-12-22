From: "Emanuele \"Lele\" Calo" <emanuele.lele.calo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ratspeak-core: honor withExperimentalVoice, declare bridge license
Date: Tue, 22 Dec 2026 16:55:22 +0000
Message-ID: <606033.patch.6f82dbb0db0e@nixpkgs.nixlore.dev>
In-Reply-To: <606033@nixpkgs.nixlore.dev>
References: <606033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606033/commits/6f82dbb0db0e60e15488c03c98bec60bce3aa6c3
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

withExperimentalVoice only changed meta.license while the host was
always built with its default features, lxst-voice included. The flag
now selects the host features. The host tests expect the default
feature set, so they run only with voice enabled.

The ratspeak-bridge and ratspeak-bridge-runtime crates are under the
PolyForm Noncommercial License 1.0.0 and are always linked into
ratspeakd, so the package is unfree with or without voice.

Pin the protocol crates by the commits listed in upstream's
release/dependency-set.json, which upstream documents as their only
identity, and expose them through host.srcs.
---
 pkgs/by-name/ra/ratspeak-core/package.nix | 107 ++++++++++++----------
 1 file changed, 60 insertions(+), 47 deletions(-)

diff --git a/pkgs/by-name/ra/ratspeak-core/package.nix b/pkgs/by-name/ra/ratspeak-core/package.nix
index ee3738c1674a..b8402237573d 100644
--- a/pkgs/by-name/ra/ratspeak-core/package.nix
+++ b/pkgs/by-name/ra/ratspeak-core/package.nix
@@ -17,7 +17,7 @@
   webkitgtk_4_1,
   wrapGAppsHook4,
   sqlite,
-  # rsLXST is an optional, experimental dependency
+  # Voice calls link rsLXST, which only allows non-commercial use with Ratspeak.
   withExperimentalVoice ? true,
 }:
 
@@ -32,6 +32,39 @@ let
     hash = "sha256-5Vvt3VAzSeBoo51wicXm4NzASmyhlYgLOH+k+ru+c7A=";
   };
 
+  # The protocol crates are path dependencies resolved from sibling checkouts.
+  # release/dependency-set.json at the release tag names the commit of each one.
+  siblings = [
+    (fetchFromGitHub {
+      name = "rsReticulum";
+      owner = "ratspeak";
+      repo = "rsReticulum";
+      rev = "bff4d6384df2842bc0fd08d6048be19c8b6fc4c4";
+      hash = "sha256-afrHZuiwCFAuoyyK2NUnzguEsfM2JwuTk85X1gqH+V0=";
+    })
+    (fetchFromGitHub {
+      name = "rsLXMF";
+      owner = "ratspeak";
+      repo = "rsLXMF";
+      rev = "86b65cd5551c51dafe201535cecbca75a009028d";
+      hash = "sha256-wegrxNlROttMV012thIJLLk+xF03BoMvCjEABZZi0lI=";
+    })
+    (fetchFromGitHub {
+      name = "rsLXST";
+      owner = "ratspeak";
+      repo = "rsLXST";
+      rev = "95ba31ca43a80f8840547b4416594fcfdb8d5722";
+      hash = "sha256-M9PG5bfrT2GkuHb67O5SETcaJywrkQHgRMGn64UeF6U=";
+    })
+    (fetchFromGitHub {
+      name = "lrgp-rs";
+      owner = "ratspeak";
+      repo = "lrgp-rs";
+      rev = "3c7e25277210082711f883a47dcd0ccb1734d612";
+      hash = "sha256-hfr5tMCtEblL5YM3HerAOyb8v03gEn9hW+SQLtUvVV0=";
+    })
+  ];
+
   # Host sidecars (ratspeakd, ratspeakctl) live in the root Cargo workspace,
   # separate from the src-tauri Cargo workspace.
   host = rustPlatform.buildRustPackage {
@@ -39,37 +72,7 @@ let
     inherit version;
     __structuredAttrs = true;
 
-    srcs = [
-      ratspeakCoreSrc
-      (fetchFromGitHub {
-        name = "rsReticulum";
-        owner = "ratspeak";
-        repo = "rsReticulum";
-        tag = "v1.6.1";
-        hash = "sha256-afrHZuiwCFAuoyyK2NUnzguEsfM2JwuTk85X1gqH+V0=";
-      })
-      (fetchFromGitHub {
-        name = "rsLXMF";
-        owner = "ratspeak";
-        repo = "rsLXMF";
-        tag = "v1.6.1";
-        hash = "sha256-wegrxNlROttMV012thIJLLk+xF03BoMvCjEABZZi0lI=";
-      })
-      (fetchFromGitHub {
-        name = "rsLXST";
-        owner = "ratspeak";
-        repo = "rsLXST";
-        tag = "v0.6.0";
-        hash = "sha256-M9PG5bfrT2GkuHb67O5SETcaJywrkQHgRMGn64UeF6U=";
-      })
-      (fetchFromGitHub {
-        name = "lrgp-rs";
-        owner = "ratspeak";
-        repo = "lrgp-rs";
-        tag = "v0.4.3";
-        hash = "sha256-hfr5tMCtEblL5YM3HerAOyb8v03gEn9hW+SQLtUvVV0=";
-      })
-    ];
+    srcs = [ ratspeakCoreSrc ] ++ siblings;
 
     sourceRoot = "ratspeak-core";
     cargoHash = "sha256-Kn8ZEC4+uBc78hONKPa4zqaRFezGF1nfvi2CYBwdBaU=";
@@ -81,6 +84,15 @@ let
       "--bin"
       "ratspeakctl"
     ];
+    # Voice calls (lxst-voice) are a default feature of the host.
+    buildNoDefaultFeatures = !withExperimentalVoice;
+    buildFeatures = lib.optionals (!withExperimentalVoice) [
+      "serial"
+      "seed"
+      "ble"
+      "hardware"
+      "web-gateway"
+    ];
 
     # Upstream sets fat LTO and codegen-units = 1 in [profile.release], which makes
     # linking very slow and memory-intensive. Disabling debuginfo in dev/test also
@@ -104,7 +116,8 @@ let
       udev
     ];
 
-    doCheck = true;
+    # The test suite expects the default feature set.
+    doCheck = withExperimentalVoice;
     # Avoid linking ~73 test binaries with release optimizations (matches upstream CI).
     checkType = "debug";
     useNextest = true;
@@ -116,7 +129,7 @@ let
       "ratspeak-host-ios"
     ];
     preCheck = ''
-      # Upstream CI skips Python interop tests when ../upstream/Reticulum is absent.
+      # The Python interop tests need a checkout of the reference implementation.
       export SKIP_PYTHON_INTEROP=1
       # buildRustPackage exports RUST_LOG="" by default, which silences EnvFilter
       # instead of letting ratspeak-diagnostics fall back to "info".
@@ -207,25 +220,25 @@ rustPlatform.buildRustPackage (finalAttrs: {
     inherit host;
   };
 
+  # nixpkgs-update: no auto update
+  # Updated together with ratspeak by its update script.
+
   meta = {
     description = "Reticulum network service and companion app behind Ratspeak";
     homepage = "https://github.com/ratspeak/ratspeak-core";
     changelog = "https://github.com/ratspeak/ratspeak-core/releases/tag/v${finalAttrs.version}";
     license =
       with lib.licenses;
-      # https://github.com/ratspeak/Ratspeak/blob/v1.0.43/NOTICE
-      AND (
-        [
-          # Ratspeak, rsReticulum, rsLXMF
-          reticulum
-          # lrgp-rs
-          mit
-        ]
-        # rsLXST is distributed under a non-free license that only allows
-        # unmodified, non-commercial use with Ratspeak.
-        # https://github.com/ratspeak/rsLXST/blob/ratspeak-v1.0.43/LICENSE
-        ++ lib.optional withExperimentalVoice unfreeRedistributable
-      );
+      AND [
+        # ratspeak-core, rsReticulum, rsLXMF
+        reticulum
+        # lrgp-rs
+        mit
+        # The ratspeak-bridge and ratspeak-bridge-runtime crates are under the
+        # PolyForm Noncommercial License 1.0.0. With voice calls, rsLXST allows
+        # only unmodified, non-commercial use with Ratspeak. See NOTICE.
+        unfreeRedistributable
+      ];
     maintainers = with lib.maintainers; [ eldios ];
     platforms = lib.platforms.linux;
     mainProgram = "ratspeak-core";
