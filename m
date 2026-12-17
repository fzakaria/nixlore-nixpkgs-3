From: "Lucas Ransan" <lucas@ransan.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] frama-c: add frama-c.withPlugins
Date: Thu, 17 Dec 2026 16:44:56 +0000
Message-ID: <603834.patch.4eded2ee91bf@nixpkgs.nixlore.dev>
In-Reply-To: <603834@nixpkgs.nixlore.dev>
References: <603834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603834/commits/4eded2ee91bfe9e424b693543eab4de96842b23f
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217164456.wnt_l3O7h29njTXcmwHViSjSiMT3IysmN81QJUnPQiE@z>

---
 pkgs/by-name/fr/frama-c/gui.nix          | 11 +++-
 pkgs/by-name/fr/frama-c/package.nix      |  1 +
 pkgs/by-name/fr/frama-c/with-plugins.nix | 74 ++++++++++++++++++++++++
 3 files changed, 84 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/fr/frama-c/with-plugins.nix

diff --git a/pkgs/by-name/fr/frama-c/gui.nix b/pkgs/by-name/fr/frama-c/gui.nix
index c9820fa24d4f..5935b334a948 100644
--- a/pkgs/by-name/fr/frama-c/gui.nix
+++ b/pkgs/by-name/fr/frama-c/gui.nix
@@ -7,7 +7,14 @@
   yarnConfigHook,
   nodejs_24,
   electron,
+
+  # Original Frama-C, used for its version and src attributes.
   frama-c,
+
+  # Potentially wrapped Frama-C command used to generate
+  # the Typescript API code, and launched by the GUI.
+  frama-c-bin ? frama-c,
+
   makeWrapper,
   makeBinaryWrapper,
   makeDesktopItem,
@@ -48,14 +55,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace src/frama-c/server.ts \
-      --subst-var-by framacBin "${lib.getExe frama-c}"
+      --subst-var-by framacBin "${lib.getExe frama-c-bin}"
   '';
 
   buildPhase = ''
     runHook preBuild
 
     # From api.sh
-    ${lib.getExe frama-c} -server-tsc src
+    ${lib.getExe frama-c-bin} -server-tsc src
 
     # Run configure.js and sandboxer.js
     make pkg
diff --git a/pkgs/by-name/fr/frama-c/package.nix b/pkgs/by-name/fr/frama-c/package.nix
index c9c305e7ebec..fcf9127c2821 100644
--- a/pkgs/by-name/fr/frama-c/package.nix
+++ b/pkgs/by-name/fr/frama-c/package.nix
@@ -113,6 +113,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
 
   passthru = {
+    withPlugins = callPackage ./with-plugins.nix { };
     gui = callPackage ./gui.nix { };
   };
 
diff --git a/pkgs/by-name/fr/frama-c/with-plugins.nix b/pkgs/by-name/fr/frama-c/with-plugins.nix
new file mode 100644
index 000000000000..3275213ccec5
--- /dev/null
+++ b/pkgs/by-name/fr/frama-c/with-plugins.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenv,
+  makeBinaryWrapper,
+  frama-c,
+  why3,
+  ocamlPackages,
+  callPackage,
+}:
+
+{
+  plugins ? [ ],
+  provers ? [ ],
+}:
+
+let
+  why3WithProvers = why3.withProvers provers;
+
+  duneDirLocations =
+    let
+      mkLocations =
+        p:
+        let
+          loc = lib.getOutput "dev" p + "/lib/ocaml/${ocamlPackages.ocaml.version}/site-lib/frama-c";
+        in
+        "frama-c:lib:" + loc + ":frama-c:libexec:" + loc;
+    in
+    lib.concatStringsSep ":" (map mkLocations plugins);
+
+  ocamlPath =
+    lib.makeSearchPathOutput "dev" "lib/ocaml/${ocamlPackages.ocaml.version}/site-lib"
+      plugins;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "${frama-c.pname}-with-plugins";
+  inherit (frama-c) version meta;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+  buildInputs = [
+    frama-c
+    why3WithProvers
+  ]
+  ++ plugins
+  ++ provers;
+
+  makeWrapperArgs = [
+    "--set"
+    "WHY3CONFIG"
+    "${why3WithProvers}/share/why3/why3.conf"
+  ]
+  ++ lib.optionals (plugins != [ ]) [
+    "--prefix"
+    "DUNE_DIR_LOCATIONS"
+    ":"
+    duneDirLocations
+
+    "--prefix"
+    "OCAMLPATH"
+    ":"
+    ocamlPath
+  ];
+
+  buildCommand = ''
+    mkdir -p "$out/bin"
+    makeWrapper "${lib.getExe frama-c}" "$out/bin/frama-c" "''${makeWrapperArgs[@]}"
+  '';
+
+  passthru.gui = callPackage ./gui.nix {
+    frama-c-bin = finalAttrs.finalPackage;
+  };
+})
