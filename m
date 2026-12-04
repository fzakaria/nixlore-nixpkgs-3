From: "greyxp1" <greyxp999@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vellum: 1.0.0 -> 2.0.1
Date: Fri, 04 Dec 2026 18:22:01 +0000
Message-ID: <597599.patch.966e8a067f7b@nixpkgs.nixlore.dev>
In-Reply-To: <597599@nixpkgs.nixlore.dev>
References: <597599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597599/commits/966e8a067f7bbcb8543901a1ade5aae1ee091358
X-GitHub-Login: greyxp1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vellum/package.nix | 23 ++++++++++++-----------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ve/vellum/package.nix b/pkgs/by-name/ve/vellum/package.nix
index 16a59cdad1b2..843b873d40a1 100644
--- a/pkgs/by-name/ve/vellum/package.nix
+++ b/pkgs/by-name/ve/vellum/package.nix
@@ -3,6 +3,7 @@
   fontconfig,
   installShellFiles,
   lib,
+  libgbm,
   libxkbcommon,
   pkg-config,
   rustPlatform,
@@ -13,19 +14,21 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "vellum";
-  version = "1.0.0";
+  version = "2.0.1";
 
   src = fetchFromGitHub {
     owner = "greyxp1";
     repo = "vellum";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-S+0z8epsGS9nFVH3vzoZ50fjdnxo4Mb2zgBJ6ryNgdU=";
+    hash = "sha256-+deKi8mwmWhDJT0ho7oGWT0yzPqNp2tnTqELrzU91q4=";
   };
 
-  cargoHash = "sha256-7v4bFe4Kuxph1BxG7tZxps/K6QzreZRLmwWATtgUmx0=";
+  cargoHash = "sha256-LwNQExvee+ZWNb7AKmBFQQJwckF/Eoc0PFmFc73aUZ8=";
 
   __structuredAttrs = true;
 
+  env.VELLUM_GEN_DIR = "generated";
+
   nativeBuildInputs = [
     installShellFiles
     pkg-config
@@ -33,20 +36,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     fontconfig
+    libgbm
     libxkbcommon
     wayland
   ];
 
   postInstall = ''
-    outputDir=$(find target -type d -path '*/build/vellum-*/out' -print -quit | head -n 1)
-
-    installManPage "$outputDir"/man/*.1
-    installShellCompletion "$outputDir"/completions/vellum.{bash,fish,nu} \
-      --zsh "$outputDir"/completions/_vellum
-
-    install -Dm644 "$outputDir"/completions/vellum.elv \
+    installManPage "$VELLUM_GEN_DIR"/man/*.1 "$VELLUM_GEN_DIR"/man/vellum.5
+    installShellCompletion "$VELLUM_GEN_DIR"/completions/vellum.{bash,fish,nu} \
+      --zsh "$VELLUM_GEN_DIR"/completions/_vellum
+    install -Dm644 "$VELLUM_GEN_DIR"/completions/vellum.elv \
       $out/share/elvish/lib/vellum.elv
-    install -Dm644 "$outputDir"/completions/_vellum.ps1 \
+    install -Dm644 "$VELLUM_GEN_DIR"/completions/_vellum.ps1 \
       $out/share/powershell/vellum.Completion.ps1
   '';
 
