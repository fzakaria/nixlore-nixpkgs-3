From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 56/81] nixos docs: use nix-doc-tools
Date: Tue, 03 Sep 2019 17:42:43 +0000
Message-ID: <68020.patch.606576ede13a@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/606576ede13a4864c546e06183ac90939d6c848f
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/Makefile                     | 75 ----------------
 .../manual/configuration/configuration.xml    |  2 +-
 nixos/doc/manual/default.nix                  | 87 +------------------
 nixos/doc/manual/manual.xml                   |  4 +-
 nixos/doc/manual/module.nix                   | 63 ++++++++++++++
 nixos/doc/manual/shell.nix                    |  9 +-
 nixos/modules/misc/documentation.nix          |  2 +-
 nixos/release.nix                             |  1 +
 8 files changed, 70 insertions(+), 173 deletions(-)
 delete mode 100644 nixos/doc/manual/Makefile
 create mode 100644 nixos/doc/manual/module.nix

diff --git a/nixos/doc/manual/Makefile b/nixos/doc/manual/Makefile
deleted file mode 100644
index 1c956bdfa59a..000000000000
--- a/nixos/doc/manual/Makefile
+++ /dev/null
@@ -1,75 +0,0 @@
-.PHONY: all
-all: out/html/index.html # format
-
-.PHONY: debug
-debug: generated manual-full.xml
-
-manual-full.xml: *.xml **/*.xml **/**/*.xml
-	xmllint --nonet --xinclude --noxincludenode manual.xml --output manual-full.xml
-
-.PHONY: format
-format:
-	nix-shell --pure -Q --packages xmlformat \
-		--run "find ../../ -iname '*.xml' -type f -print0 | xargs -0 -I{} -n1 \
-		xmlformat --config-file '../xmlformat.conf' -i {}"
-
-.PHONY: fix-misc-xml
-fix-misc-xml:
-	find . -iname '*.xml' -type f \
-		-exec ../varlistentry-fixer.rb {} ';'
-
-.PHONY: clean
-clean:
-	rm -f manual-full.xml generated
-
-generated:
-	nix-build ../../release.nix \
-		--attr manualGeneratedSources.x86_64-linux \
-		--out-link ./generated
-
-doc-support: default.nix # !!!                     vvvvvvvvvvvv
-	nix-build ../../release.nix -A doc-support.x86_64-linux --out-link ./doc-support
-
-
-out/html/index.html: doc-support manual-full.xml
-	mkdir -p out/html
-	xsltproc \
-		--nonet --xinclude \
-		--output $@ \
-		doc-support/chunk-xhtml.xsl \
-		./manual-full.xml
-
-	# Assert that every generated HTML file has a ToC
-	for f in $$(find ./out/html -name '*.html'); do \
-		grep -q 'class="toc"' "$$f"; \
-	done
-
-	cp doc-support/elasticlunr/elasticlunr.min.js out/html/
-	cp doc-support/search.js out/html/
-	mkdir -p out/html/highlightjs
-	cp -r doc-support/highlightjs/highlight.pack.js out/html/highlightjs/
-	cp -r doc-support/highlightjs/LICENSE out/html/highlightjs/
-	cp -r doc-support/highlightjs/mono-blue.css out/html/highlightjs/
-	cp -r doc-support/highlightjs/loader.js out/html/highlightjs/
-
-	docbook-index \
-		./manual-full.xml \
-		./out/html/ \
-		./out/html/index.js
-
-	mkdir -p out/html/highlightjs/
-
-	mkdir -p out/html/images/callouts
-	cp doc-support/xsl/docbook/images/callouts/*.svg out/html/images/callouts/
-	chmod u+w -R out/html/
-
-out/html/extra:
-	chmod u+w -R out/html/
-	cp doc-support/elasticlunr/elasticlunr.min.js out/html/
-	cp doc-support/search.js out/html/
-	cp doc-support/style.css out/html/
-	mkdir -p out/html/highlightjs
-	cp -r doc-support/highlightjs/highlight.pack.js out/html/highlightjs/
-	cp -r doc-support/highlightjs/LICENSE out/html/highlightjs/
-	cp -r doc-support/highlightjs/mono-blue.css out/html/highlightjs/
-	cp -r doc-support/highlightjs/loader.js out/html/highlightjs/
diff --git a/nixos/doc/manual/configuration/configuration.xml b/nixos/doc/manual/configuration/configuration.xml
index b65e92e11145..0197eb9b3a23 100644
--- a/nixos/doc/manual/configuration/configuration.xml
+++ b/nixos/doc/manual/configuration/configuration.xml
@@ -18,7 +18,7 @@
  <xi:include href="networking.xml" />
  <xi:include href="linux-kernel.xml" />
  <xi:include href="matrix.xml" />
- <xi:include href="../doc-support/modules.xml" xpointer="xpointer(//section[@id='modules']/*)" />
+ <xi:include href="../generated/modules.xml" xpointer="xpointer(//section[@id='modules']/*)" />
  <xi:include href="profiles.xml" />
  <xi:include href="kubernetes.xml" />
 <!-- Apache; libvirtd virtualisation -->
diff --git a/nixos/doc/manual/default.nix b/nixos/doc/manual/default.nix
index 0598da3839e2..38725e46d0f6 100644
--- a/nixos/doc/manual/default.nix
+++ b/nixos/doc/manual/default.nix
@@ -1,86 +1 @@
-{ pkgs, options, config, version, revision, extraSources ? [] }:
-
-with pkgs;
-
-let
-  lib = pkgs.lib;
-
-  # We need to strip references to /nix/store/* from options,
-  # including any `extraSources` if some modules came from elsewhere,
-  # or else the build will fail.
-  #
-  # E.g. if some `options` came from modules in ${pkgs.customModules}/nix,
-  # you'd need to include `extraSources = [ pkgs.customModules ]`
-  prefixesToStrip = map (p: "${toString p}/") ([ ../../.. ] ++ extraSources);
-  stripAnyPrefixes = lib.flip (lib.fold lib.removePrefix) prefixesToStrip;
-
-  optionsDoc = buildPackages.nixosOptionsDoc {
-    inherit options revision;
-    transformOptions = opt: opt // {
-      # Clean up declaration sites to not refer to the NixOS source tree.
-      declarations = map stripAnyPrefixes opt.declarations;
-    };
-  };
-
-  sources = lib.sourceFilesBySuffices ./. [".xml"];
-
-  modulesDoc = builtins.toFile "modules.xml" ''
-    <section xmlns:xi="http://www.w3.org/2001/XInclude" id="modules">
-    ${(lib.concatMapStrings (path: ''
-      <xi:include href="${path}" />
-    '') (lib.catAttrs "value" config.meta.doc))}
-    </section>
-  '';
-
-  generatedSources = runCommand "generated-docbook" {} ''
-    mkdir $out
-    ln -s ${modulesDoc} $out/modules.xml
-    ln -s ${optionsDoc.optionsDocBook} $out/options-db.xml
-    printf "%s" "${version}" > $out/nixos-version
-  '';
-
-  doc-support = pkgs.nix-doc-tools {
-    name = "nixpkgs-manual";
-    extra-paths = [
-      generatedSources
-    ];
-  };
-
-in rec {
-  inherit generatedSources;
-
-  inherit (optionsDoc) optionsJSON optionsXML optionsDocBook;
-
-  manual = pkgs.stdenv.mkDerivation {
-    name = "nixpkgs-manual";
-
-    buildInputs = with pkgs; [ pandoc libxml2 libxslt zip jing xmlformat
-      docbook-index ];
-
-      src = ./.;
-
-      postPatch = ''
-        # Ensures we don't have the developer's files in the input.
-        rm -rf ./out
-        rm -f ./doc-support
-        ln -s ${doc-support} ./doc-support
-      '';
-
-      installPhase = ''
-        dest="$out/share/doc/nixpkgs"
-        mkdir -p "$(dirname "$dest")"
-        mv out/html "$dest"
-        mv out/epub/manual.epub "$dest/nixpkgs-manual.epub"
-
-        mkdir -p $out/nix-support/
-        echo "doc manual $dest index.html" >> $out/nix-support/hydra-build-products
-        echo "doc manual $dest nixpkgs-manual.epub" >> $out/nix-support/hydra-build-products
-      '';
-
-      passthru = {
-        inherit doc-support;
-      };
-  };
-
-  manualHTML = manual;
-}
+(import ../../release.nix {}).manualHTML."${builtins.currentSystem}"
diff --git a/nixos/doc/manual/manual.xml b/nixos/doc/manual/manual.xml
index 127a66f40cba..67ca1e48b123 100644
--- a/nixos/doc/manual/manual.xml
+++ b/nixos/doc/manual/manual.xml
@@ -5,7 +5,7 @@
       xml:id="book-nixos-manual">
  <info>
   <title>NixOS Manual</title>
-  <subtitle>Version <xi:include href="./doc-support/version" parse="text" />
+  <subtitle>Version <xi:include href="./generated/nixos-version" parse="text" />
   </subtitle>
  </info>
  <preface xml:id="preface">
@@ -32,7 +32,7 @@
  <xi:include href="development/development.xml" />
  <appendix xml:id="ch-options">
   <title>Configuration Options</title>
-  <xi:include href="./doc-support/options-db.xml"
+  <xi:include href="./generated/options-db.xml"
                 xpointer="configuration-variable-list" />
  </appendix>
  <xi:include href="release-notes/release-notes.xml" />
diff --git a/nixos/doc/manual/module.nix b/nixos/doc/manual/module.nix
new file mode 100644
index 000000000000..e82f5dc32251
--- /dev/null
+++ b/nixos/doc/manual/module.nix
@@ -0,0 +1,63 @@
+{ pkgs, options, config, version, revision, extraSources ? [] }:
+
+with pkgs;
+
+let
+  lib = pkgs.lib;
+
+  # We need to strip references to /nix/store/* from options,
+  # including any `extraSources` if some modules came from elsewhere,
+  # or else the build will fail.
+  #
+  # E.g. if some `options` came from modules in ${pkgs.customModules}/nix,
+  # you'd need to include `extraSources = [ pkgs.customModules ]`
+  prefixesToStrip = map (p: "${toString p}/") ([ ../../.. ] ++ extraSources);
+  stripAnyPrefixes = lib.flip (lib.fold lib.removePrefix) prefixesToStrip;
+
+  optionsDoc = buildPackages.nixosOptionsDoc {
+    inherit options revision;
+    transformOptions = opt: opt // {
+      # Clean up declaration sites to not refer to the NixOS source tree.
+      declarations = map stripAnyPrefixes opt.declarations;
+    };
+  };
+
+  sources = lib.sourceFilesBySuffices ./. [".nix" ".xml"];
+
+  modulesDoc = builtins.toFile "modules.xml" ''
+    <section xmlns:xi="http://www.w3.org/2001/XInclude" id="modules">
+    ${(lib.concatMapStrings (path: ''
+      <xi:include href="${path}" />
+    '') (lib.catAttrs "value" config.meta.doc))}
+    </section>
+  '';
+
+  generatedSources = runCommand "generated-docbook" {} ''
+    mkdir $out
+    ln -s ${modulesDoc} $out/modules.xml
+    ln -s ${optionsDoc.optionsDocBook} $out/options-db.xml
+    printf "%s" "${version}" > $out/nixos-version
+  '';
+in rec {
+  inherit generatedSources;
+
+  inherit (optionsDoc) optionsJSON optionsXML optionsDocBook;
+
+  manual = pkgs.nix-doc-tools {
+    name = "nixpkgs-manual";
+    src = sources;
+    generated-files = [
+      generatedSources
+    ];
+  };
+
+  manualHTML = manual;
+  manualHTMLShell = pkgs.nix-doc-tools {
+    name = "nixpkgs-manual";
+    src = ./.;
+    generated-files = [
+      generatedSources
+    ];
+    nix-shell = true;
+  };
+}
diff --git a/nixos/doc/manual/shell.nix b/nixos/doc/manual/shell.nix
index 9a0a92e7c74f..07f4d1429102 100644
--- a/nixos/doc/manual/shell.nix
+++ b/nixos/doc/manual/shell.nix
@@ -1,8 +1 @@
-let
-  pkgs = import ../../.. { };
-in
-pkgs.mkShell {
-  name = "nixos-manual";
-
-  buildInputs = with pkgs; [ xmlformat jing xmloscopy ruby libxml2 libxslt docbook-index ];
-}
+(import ../../release.nix {}).manualHTMLShell."${builtins.currentSystem}"
diff --git a/nixos/modules/misc/documentation.nix b/nixos/modules/misc/documentation.nix
index deecb005270f..a741b33872c5 100644
--- a/nixos/modules/misc/documentation.nix
+++ b/nixos/modules/misc/documentation.nix
@@ -13,7 +13,7 @@ let
     It isn't perfect, but it seems to cover a vast majority of use cases.
     Caveat: even if the package is reached by a different means,
     the path above will be shown and not e.g. `${config.services.foo.package}`. */
-  manual = import ../../doc/manual rec {
+  manual = import ../../doc/manual/module.nix rec {
     inherit pkgs config;
     version = config.system.nixos.release;
     revision = "release-${version}";
diff --git a/nixos/release.nix b/nixos/release.nix
index ff941ec34ccd..3cedd7c60aae 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -128,6 +128,7 @@ in rec {
   channel = import lib/make-channel.nix { inherit pkgs nixpkgs version versionSuffix; };
 
   manualHTML = buildFromConfig ({ ... }: { }) (config: config.system.build.manual.manualHTML);
+  manualHTMLShell = buildFromConfig ({ ... }: { }) (config: config.system.build.manual.manualHTMLShell);
   doc-support = buildFromConfig ({ ... }: { }) (config: config.system.build.manual.manualHTML.doc-support);
   manual = manualHTML; # TODO(@oxij): remove eventually
   manualEpub = (buildFromConfig ({ ... }: { }) (config: config.system.build.manual.manualEpub));
