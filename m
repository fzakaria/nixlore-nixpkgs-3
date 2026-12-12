From: "Dmitry Alekhine" <dmfr2021y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qaic: init at 01.00.51
Date: Sat, 12 Dec 2026 21:23:20 +0000
Message-ID: <601539.patch.b6b65c2d093f@nixpkgs.nixlore.dev>
In-Reply-To: <601539@nixpkgs.nixlore.dev>
References: <601539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601539/commits/b6b65c2d093f9378f61beb9108fba23261efae23
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Dmitry Alekhine <dmfr2021y@gmail.com>
---
 pkgs/by-name/qa/qaic/package.nix   | 78 ++++++++++++++++++++++++++++++
 pkgs/top-level/release-haskell.nix |  1 +
 2 files changed, 79 insertions(+)
 create mode 100644 pkgs/by-name/qa/qaic/package.nix

diff --git a/pkgs/by-name/qa/qaic/package.nix b/pkgs/by-name/qa/qaic/package.nix
new file mode 100644
index 000000000000..a2767e4f3fe4
--- /dev/null
+++ b/pkgs/by-name/qa/qaic/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  haskell,
+  writeText,
+}:
+
+let
+  haskellPackages = haskell.packages.ghc9103;
+  src = fetchFromGitHub {
+    owner = "qualcomm";
+    repo = "QAIC";
+    rev = "a66a0019fb488abae955bbc9b3a9de3dc15962d0";
+    hash = "sha256-L8XWR4mZaokiIFrpEXILvlFLjSYlZNszHjJBjYNbyw8=";
+  };
+in
+haskellPackages.mkDerivation {
+  pname = "qaic";
+  version = "01.00.51";
+
+  inherit src;
+
+  sourceRoot = "${src.name}/src";
+
+  isLibrary = false;
+  isExecutable = true;
+  doHaddock = false;
+
+  executableHaskellDepends = with haskellPackages; [
+    array
+    base
+    binary
+    bytestring
+    containers
+    directory
+    filepath
+    mtl
+    parsec
+    pretty
+    process
+    syb
+    text
+    transformers
+  ];
+
+  preBuild = ''
+    cat ${writeText "qaic-version-info.hs" ''
+      gitcommit :: String
+      gitcommit = "${src.rev}"
+      ghcVersion :: String
+      ghcVersion = "${haskellPackages.ghc.version}"
+      cabalVersion :: String
+      cabalVersion = "cabal-install not used"
+      platform :: String
+      platform = "${stdenv.buildPlatform.system}"
+    ''} >> Compiler/Version.hs
+
+    ghc -dynamic -O2 -outputdir build/file2hs -o file2hs-tool file2hs/file2hs.hs
+    for name in Stub Skel CStub Env Allocator Wstring Slim; do
+      ./file2hs-tool "Language.SO.$name" source \
+        < "Language/SO/$name.c" > "Language/SO/$name.hs"
+    done
+  '';
+
+  postInstall = ''
+    install -Dm644 ../LICENSE.txt $out/share/licenses/qaic/LICENSE.txt
+    mkdir -p $out/share/qaic
+    cp -r ../inc $out/share/qaic/idl
+  '';
+
+  description = "Qualcomm IDL compiler for FastRPC stubs and DSP skeletons";
+  homepage = "https://github.com/qualcomm/QAIC";
+  license = lib.licenses.bsd3Clear;
+  mainProgram = "qaic";
+  maintainers = with lib.maintainers; [ dmfrpro ];
+  platforms = lib.platforms.unix;
+}
diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index 83096bc16cd0..2b2e0b2be469 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -317,6 +317,7 @@ let
         pinboard-notes-backup
         pretty-simple
         purenix
+        qaic
         shake
         shellcheck
         shellcheck-minimal
