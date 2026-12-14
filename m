From: "Valentin Gagarin" <valentin.gagarin@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixpkgs-manual: build identifiers' current locations
Date: Mon, 14 Dec 2026 23:03:27 +0000
Message-ID: <602544.patch.397dabfc673a@nixpkgs.nixlore.dev>
In-Reply-To: <602544@nixpkgs.nixlore.dev>
References: <602544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602544/commits/397dabfc673ae92b6441873ab18f482c111119a9
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/README.md               | 15 ++++++++++
 doc/doc-support/package.nix | 56 ++++++++++++++++++++++++++-----------
 2 files changed, 55 insertions(+), 16 deletions(-)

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
