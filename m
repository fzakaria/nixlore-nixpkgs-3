From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] basalt-llm: 0.8.0 -> 0.9.0
Date: Fri, 18 Dec 2026 17:57:09 +0000
Message-ID: <604330.patch.e115857f5e84@nixpkgs.nixlore.dev>
In-Reply-To: <604330@nixpkgs.nixlore.dev>
References: <604330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604330/commits/e115857f5e8480c231338b81be7a5014a8252a15
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jesdga95/basalt/compare/v0.8.0...v0.9.0

Changelog: https://github.com/jesdga95/basalt/releases/tag/v0.9.0
---
 pkgs/by-name/ba/basalt-llm/package.nix | 17 ++++-------------
 1 file changed, 4 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ba/basalt-llm/package.nix b/pkgs/by-name/ba/basalt-llm/package.nix
index 0859e52a3515..40408db13adc 100644
--- a/pkgs/by-name/ba/basalt-llm/package.nix
+++ b/pkgs/by-name/ba/basalt-llm/package.nix
@@ -41,7 +41,7 @@ let
 in
 backendStdenv.mkDerivation (finalAttrs: {
   pname = "basalt-llm";
-  version = "0.8.0";
+  version = "0.9.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -50,18 +50,9 @@ backendStdenv.mkDerivation (finalAttrs: {
     owner = "jesdga95";
     repo = "basalt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3gClVGppM6rMLjKafJuoxM9eh6tGiPnTrbMK2LQ/ulU=";
+    hash = "sha256-pVc6uPl8KPRC6PIdchGhMiiU0kIm5lKJccZl5Tof8s4=";
   };
 
-  postPatch =
-    # `basalt serve` refuses to start unless the Python packages match uv.lock exactly: only check their presence
-    ''
-      substituteInPlace serve/doctor.py \
-        --replace-fail \
-          'return {d["name"]: versions.get(d["name"], "") for d' \
-          'return {d["name"]: "" for d'
-    '';
-
   nativeBuildInputs = [
     autoAddDriverRunpath
     cmake
@@ -99,7 +90,7 @@ backendStdenv.mkDerivation (finalAttrs: {
     mkdir -p $root/bin $root/tools/migrations $root/data $root/.venv/bin
 
     pushd ..
-    install -Dm755 bin/basalt bin/basalt-bench bin/basalt-vision -t $root/bin
+    install -Dm755 bin/basalt bin/basalt-bench bin/basalt-device bin/basalt-vision -t $root/bin
     cp -r serve $root/
     rm -rf $root/serve/tests
     install -Dm644 tools/tokenizer.py tools/model_file.py -t $root/tools
@@ -112,7 +103,7 @@ backendStdenv.mkDerivation (finalAttrs: {
     ln -s ${lib.getExe pythonEnv} $root/.venv/bin/python
 
     mkdir -p $out/bin
-    for prog in basalt basalt-bench basalt-vision; do
+    for prog in basalt basalt-bench basalt-device basalt-vision; do
       ln -s $root/bin/$prog $out/bin/$prog
     done
 
