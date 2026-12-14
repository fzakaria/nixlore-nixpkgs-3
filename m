From: "Valentin Gagarin" <valentin.gagarin@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos-render-docs: build identifiers' current locations
Date: Mon, 14 Dec 2026 23:03:27 +0000
Message-ID: <602544.patch.c75ef26c9c79@nixpkgs.nixlore.dev>
In-Reply-To: <602544@nixpkgs.nixlore.dev>
References: <602544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602544/commits/c75ef26c9c79185f463d6931f748d8889730a9a5
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/README.md                | 15 ++++++++++
 doc/doc-support/package.nix  | 56 +++++++++++++++++++++++++-----------
 nixos/doc/manual/default.nix | 52 ++++++++++++++++++++++++---------
 nixos/release.nix            |  3 ++
 4 files changed, 96 insertions(+), 30 deletions(-)

diff --git a/doc/README.md b/doc/README.md
index 3e6a9657ed50..ebdf9330e3e0 100644
--- a/doc/README.md
+++ b/doc/README.md
@@ -41,6 +41,21 @@ If the `nixos-render-docs` source-code changes, `devmode` must be restarted.
 To build the documentation, run `nix-build doc`.
 A successful build is stored in `./result/share/doc/nixpkgs/manual.html`.
 
+### Updating redirects
+
+After adding content or moving it to another page, update the [redirects file](../pkgs/by-name/ni/nixos-render-docs/README.md#redirects-system) within the developer environment:
+
+```ShellSession
+$ redirects update-locations < $(nix-build --no-out-link -A locations)
+```
+
+This does not handle renamed or removed identifiers; run `redirects rename-identifier` or `redirects remove-and-redirect` for those before updating.
+If you updated first, repair a rename with:
+
+```ShellSession
+$ redirects remove-and-redirect <old-identifier> <new-identifier>
+```
+
 ### Testing redirects
 
 Once you have a successful build, you can open the aforementioned path in a browser along with the anchor, and observe the redirection.
diff --git a/doc/doc-support/package.nix b/doc/doc-support/package.nix
index 5533a4ca38c9..27b3e28db6f3 100644
--- a/doc/doc-support/package.nix
+++ b/doc/doc-support/package.nix
@@ -52,6 +52,22 @@ stdenvNoCC.mkDerivation (
       inherit (lib.evalModules { modules = [ ../../modules/generic/meta-maintainers.nix ]; }) options;
       transformOptions = opt: hide-lib (mapURLs opt);
     };
+
+    args = [
+      "--manpage-urls=./manpage-urls.json"
+      "--redirects=./redirects.json"
+      "--revision=${nixpkgs.rev or "master"}"
+      "--stylesheet=style.css"
+      "--stylesheet=highlightjs/mono-blue.css"
+      "--script=./highlightjs/highlight.pack.js"
+      "--script=./highlightjs/loader.js"
+      "--script=./anchor.min.js"
+      "--script=./anchor-use.js"
+      "--sidebar-depth=3"
+      "--experimental-config=./nav.json"
+      "--header=${./header.html}"
+      "--no-navheader"
+    ];
   in
   {
     version = lib.trivial.release;
@@ -85,9 +101,7 @@ stdenvNoCC.mkDerivation (
       ln -s ${docs.generic.meta-maintainers.optionsJSON}/share/doc/nixos/options.json ./options-modules-generic-meta-maintainers.json
     '';
 
-    buildPhase = ''
-      runHook preBuild
-
+    preBuild = ''
       substituteInPlace ./languages-frameworks/python.section.md \
         --subst-var-by python-interpreter-table "$(<"${pythonInterpreterTable}")"
 
@@ -106,21 +120,13 @@ stdenvNoCC.mkDerivation (
         ${documentation-highlighter}/loader.js
 
       cp -t out ./style.css ./anchor.min.js ./anchor-use.js
+    '';
+
+    buildPhase = ''
+      runHook preBuild
 
       nixos-render-docs manual html \
-        --manpage-urls ./manpage-urls.json \
-        --redirects ./redirects.json \
-        --revision ${nixpkgs.rev or "master"} \
-        --stylesheet style.css \
-        --stylesheet highlightjs/mono-blue.css \
-        --script ./highlightjs/highlight.pack.js \
-        --script ./highlightjs/loader.js \
-        --script ./anchor.min.js \
-        --script ./anchor-use.js \
-        --sidebar-depth 3 \
-        --experimental-config ./nav.json \
-        --header ${./header.html}\
-        --no-navheader \
+        ${lib.escapeShellArgs args} \
         manual.md \
         out/index.html
 
@@ -171,6 +177,24 @@ stdenvNoCC.mkDerivation (
           ];
         };
 
+      locations = finalAttrs.finalPackage.overrideAttrs {
+        pname = "nixpkgs-manual-locations";
+
+        buildPhase = ''
+          runHook preBuild
+
+          nixos-render-docs manual html \
+            ${lib.escapeShellArgs args} \
+            --dump-locations \
+            manual.md \
+            out/index.html > "$out"
+
+          runHook postBuild
+        '';
+
+        dontInstall = true;
+      };
+
       tests = {
         # Don't run this in CI because it's not reproducible
         manpage-urls = callPackage ../tests/manpage-urls.nix { };
diff --git a/nixos/doc/manual/default.nix b/nixos/doc/manual/default.nix
index 07deebc32b46..cd334948d4f3 100644
--- a/nixos/doc/manual/default.nix
+++ b/nixos/doc/manual/default.nix
@@ -24,6 +24,8 @@ let
     types
     mkOption
     escapeShellArg
+    escapeShellArgs
+    optional
     concatMapStringsSep
     sortOn
     sourceFilesBySuffices
@@ -179,6 +181,25 @@ let
       };
   };
 
+  renderArgs = [
+    "--manpage-urls=${manpageUrls}"
+  ]
+  ++ optional checkRedirects "--redirects=${./redirects.json}"
+  ++ [
+    "--revision=${revision}"
+    "--generator=nixos-render-docs ${pkgs.lib.version}"
+    "--stylesheet=style.css"
+    "--stylesheet=highlightjs/mono-blue.css"
+    "--script=./highlightjs/highlight.pack.js"
+    "--script=./highlightjs/loader.js"
+    "--script=./anchor.min.js"
+    "--script=./anchor-use.js"
+    "--sidebar-depth=4"
+    "--header=${./header.html}"
+    "--no-navheader"
+    "--experimental-config=nav.json"
+  ];
+
 in
 rec {
   inherit (optionsDoc) optionsJSON optionsNix optionsDocBook;
@@ -206,20 +227,7 @@ rec {
         ${prepareManualFromMD}
 
         nixos-render-docs -j $NIX_BUILD_CORES manual html \
-          --manpage-urls ${manpageUrls} \
-          ${if checkRedirects then "--redirects ${./redirects.json}" else ""} \
-          --revision ${escapeShellArg revision} \
-          --generator "nixos-render-docs ${pkgs.lib.version}" \
-          --stylesheet style.css \
-          --stylesheet highlightjs/mono-blue.css \
-          --script ./highlightjs/highlight.pack.js \
-          --script ./highlightjs/loader.js \
-          --script ./anchor.min.js \
-          --script ./anchor-use.js \
-          --sidebar-depth 4 \
-          --header ${./header.html}\
-          --no-navheader \
-          --experimental-config nav.json \
+          ${escapeShellArgs renderArgs} \
           ./manual.md \
           $dst/${common.indexPath}
 
@@ -230,6 +238,22 @@ rec {
         echo "doc manual $dst" >> $out/nix-support/hydra-build-products
       ''; # */
 
+  manualLocations =
+    runCommand "nixos-manual-locations"
+      {
+        nativeBuildInputs = [ buildPackages.nixos-render-docs ];
+        inputs = sourceFilesBySuffices ./. [ ".md" ];
+      }
+      ''
+        ${prepareManualFromMD}
+
+        nixos-render-docs -j $NIX_BUILD_CORES manual html \
+          ${escapeShellArgs renderArgs} \
+          --dump-locations \
+          ./manual.md \
+          ${common.indexPath} > $out
+      '';
+
   # Alias for backward compatibility. TODO(@oxij): remove eventually.
   manual = manualHTML;
 
diff --git a/nixos/release.nix b/nixos/release.nix
index 58cf13a85da9..765b0e42801c 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -199,6 +199,9 @@ rec {
 
   manualHTML = buildFromConfig ({ ... }: { }) (config: config.system.build.manual.manualHTML);
   manual = manualHTML; # TODO(@oxij): remove eventually
+  manualLocations = buildFromConfig ({ ... }: { }) (
+    config: config.system.build.manual.manualLocations
+  );
   manualEpub = (buildFromConfig ({ ... }: { }) (config: config.system.build.manual.manualEpub));
   nixos-configuration-reference-manpage = buildFromConfig ({ ... }: { }) (
     config: config.system.build.manual.nixos-configuration-reference-manpage
