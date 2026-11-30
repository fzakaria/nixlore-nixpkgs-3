From: "Mateusz Wykurz" <wykurz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rcp: 0.42.0 -> 0.45.0
Date: Mon, 30 Nov 2026 05:16:12 +0000
Message-ID: <595386.patch.982e80f489ed@nixpkgs.nixlore.dev>
In-Reply-To: <595386@nixpkgs.nixlore.dev>
References: <595386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595386/commits/982e80f489eded6b2fd7419b7789b8d0f04d1ee5
X-GitHub-Login: wykurz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/wykurz/rcp/blob/v0.45.0/CHANGELOG.md

Assisted-by: Antigravity (Gemini 4 Neon)
Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/rc/rcp/package.nix | 37 ++++++++++++++-------------------
 1 file changed, 16 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/rc/rcp/package.nix b/pkgs/by-name/rc/rcp/package.nix
index 8f7af25c7aba..07debe2953c1 100644
--- a/pkgs/by-name/rc/rcp/package.nix
+++ b/pkgs/by-name/rc/rcp/package.nix
@@ -2,49 +2,44 @@
   lib,
   pkgsStatic,
   fetchFromGitHub,
-  aws-lc,
-  pkg-config,
 }:
 
 pkgsStatic.rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rcp";
-  version = "0.42.0";
+  version = "0.45.0";
 
   src = fetchFromGitHub {
     owner = "wykurz";
     repo = "rcp";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-3vpIPj376RKrgFKAKE0Y4bhHrc3/UNlth4xq2OnziBg=";
+    hash = "sha256-din0HBTAly4BuXeK12znn+ZowVA7lBAmmcGRKXtGDFg=";
   };
 
-  cargoHash = "sha256-OtaxWhT9X4stYY/hDYd632YHoQwX2B4FpqYufmlAK3M=";
+  cargoHash = "sha256-IUS1Le0csCHRruAC4/GTmufRATNTiLQLZ7zyj9BYltY=";
+
+  # Omit heavy/harness-only `extended-tests` suites without changing production binaries.
+  buildNoDefaultFeatures = true;
 
   # Enable upstream's Nix sandbox test filter without replacing nixpkgs'
-  # target-specific Rust flags. Keep this config identical in both phases so
-  # Cargo can reuse the release artifacts built before the checks.
+  # target-specific Rust flags. Keep rustflags identical in both phases, and
+  # disable ThinLTO, heavy -O3 passes, and DWARF emission for test executables only.
   cargoBuildFlags = [
     "--config"
     ''target.'cfg(all())'.rustflags=["--cfg","tokio_unstable","--cfg","rcp_nix_sandbox"]''
   ];
-  cargoTestFlags = finalAttrs.cargoBuildFlags;
+  cargoTestFlags = finalAttrs.cargoBuildFlags ++ [
+    "--config"
+    "profile.release.lto=false"
+    "--config"
+    "profile.release.opt-level=1"
+    "--config"
+    "profile.release.debug=0"
+  ];
 
   # fixtures that mutate process-global admission, congestion, hook and file-descriptor
   # state are only supported under nextest's process isolation or single-threaded libtest
   dontUseCargoParallelTests = true;
 
-  nativeBuildInputs = [
-    pkg-config
-  ];
-
-  buildInputs = [
-    aws-lc
-  ];
-
-  # pkgsStatic propagates build inputs for libraries, but this package only installs executables.
-  postFixup = ''
-    rm -f "$out/nix-support/propagated-build-inputs"
-  '';
-
   # Keep the static executable package free of runtime dependencies.
   allowedReferences = [ ];
 
