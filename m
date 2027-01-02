From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graphite: 0-unstable-2026-11-23 -> 0.9.0
Date: Sat, 02 Jan 2027 17:15:12 +0000
Message-ID: <610684.patch.50c46e3eb16a@nixpkgs.nixlore.dev>
In-Reply-To: <610684@nixpkgs.nixlore.dev>
References: <610684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610684/commits/50c46e3eb16ada5fefb0ddda1466fd18556075d4
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/graphite/package.nix  | 161 ++++++++++----------------
 pkgs/by-name/gr/graphite/sources.json |  23 ++++
 pkgs/by-name/gr/graphite/update.nu    |  36 ++++--
 3 files changed, 108 insertions(+), 112 deletions(-)
 create mode 100644 pkgs/by-name/gr/graphite/sources.json

diff --git a/pkgs/by-name/gr/graphite/package.nix b/pkgs/by-name/gr/graphite/package.nix
index 6c540348c09e..daa083ed8eee 100644
--- a/pkgs/by-name/gr/graphite/package.nix
+++ b/pkgs/by-name/gr/graphite/package.nix
@@ -2,132 +2,96 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchzip,
+  fetchurl,
   rustPlatform,
-  fetchNpmDeps,
   rustc,
   cargo,
-  npmHooks,
-  lld,
   pkg-config,
-  binaryen,
   cargo-about,
-  nodejs,
-  wasm-bindgen-cli_0_2_129,
-  xz,
   removeReferencesTo,
-  cef-binary,
   wayland,
-  openssl,
   aws-lc,
   vulkan-loader,
   libGL,
   libxkbcommon,
-  libxcursor,
   libx11,
   libxcb,
+  libxfixes,
+  libxi,
+  fontconfig,
+  dbus,
 }:
 
 let
-  version = "0-unstable-2026-11-23";
-  rev = "73c1da7404b2182ab92fbb2ed9957af627c1ddc7";
-
-  srcHash = "sha256-QDj9epOE+CPwNxH1/kzkXIlW7EGH1cgeL5mJGaLNUyY=";
-  cargoHash = "sha256-bNWPcqc94NGbQMXUl960pfsjxHO8YzWZpzOLxlD9DBk=";
-  npmHash = "sha256-VUNW+YfBvJc3EyigULBdv4Uqb+vKgTjrDMOAVk1DCvI=";
-
-  brandingRev = "38176c494d7cf0bde3bdf45e6a318ae6a9d89229";
-  brandingHash = "sha256-w5vHwBDJA5i3ygcH1Qp1K/W+qI0BiZTzVjEaA0drtmg=";
+  sources = lib.importJSON ./sources.json;
+
+  unpackArchives =
+    lockFile: directory: archives:
+    ''
+      mkdir -p ${directory}
+      # Upstream's build downloads the archives again unless their directory
+      # contains a copy of the lock file.
+      cp ${lockFile} ${directory}
+    ''
+    + lib.concatMapStrings (archive: ''
+      tar -xf ${fetchurl archive} -C ${directory} --strip-components=1
+    '') archives;
+
+  dlopenLibraries = [
+    dbus
+    fontconfig
+    libGL
+    libx11
+    libxcb
+    libxfixes
+    libxi
+    libxkbcommon
+    vulkan-loader
+    wayland
+  ];
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "graphite";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "GraphiteEditor";
     repo = "Graphite";
-    inherit rev;
-    hash = srcHash;
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-8ev4Or7af/5iQvqa+b1NSxf8XKo+th3lCywFSHzJ2wI=";
   };
 
-  branding = fetchzip {
-    url = "https://github.com/Keavon/graphite-branded-assets/archive/${brandingRev}.tar.gz";
-    hash = brandingHash;
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-BCQO6X/gq5b33S4/WTJ7Him99BRPGvx9iZQ06rWtc1Q=";
   };
 
-  libraries = [
-    stdenv.cc.cc.lib
-    stdenv.cc.libc.out
-    vulkan-loader
-    libGL
-    wayland
-    openssl
-    aws-lc
-    libxkbcommon
-    libxcursor
-    libxcb
-    libx11
-  ];
-  cefPath = cef-binary.overrideAttrs (finalAttrs: {
-    pname = "cef-path";
-    postInstall = ''
-      find $out -mindepth 1 -delete
-      strip ./Release/*.so*
-      mv ./Release/* $out/
-      find "./Resources/locales" -maxdepth 1 -type f ! -name 'en-US.pak' -delete
-      mv ./Resources/* $out/
-      mv ./include $out/
-
-      cat ./CREDITS.html | ${xz}/bin/xz -9 -e -c > $out/CREDITS.html.xz
-    '';
-  });
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "graphite";
-  inherit version src;
-
   nativeBuildInputs = [
     rustPlatform.cargoSetupHook
     rustc
     cargo
-    lld
     pkg-config
-    npmHooks.npmConfigHook
-    binaryen
-    wasm-bindgen-cli_0_2_129
-    nodejs
     cargo-about
     removeReferencesTo
   ];
 
-  buildInputs = libraries;
-
-  cargoDeps = rustPlatform.fetchCargoVendor {
-    src = finalAttrs.src;
-    hash = cargoHash;
-  };
-
-  npmDeps = fetchNpmDeps {
-    inherit (finalAttrs) pname version;
-    src = "${finalAttrs.src}/frontend";
-    hash = npmHash;
-  };
-  npmRoot = "frontend";
+  buildInputs = [ aws-lc ];
 
   postPatch = ''
-    mkdir branding
-    cp -r ${branding}/* branding
-    cp $src/.branding branding/.branding
-
-    substituteInPlace $cargoDepsCopy/*/cef-dll-sys-*/build.rs \
-      --replace-fail \
-        'download_cef::check_archive_json(&package_version, &path.to_string_lossy())?;' \
-        ""
-  '';
+    # Upstream sets the version only in its release workflow
+    substituteInPlace Cargo.toml \
+      --replace-fail 'version = "0.0.0"' 'version = "${finalAttrs.version}"'
+
+    ${unpackArchives ".branding" "branding" sources.branding}
+    ${unpackArchives "desktop/ui-egui/.assets" "desktop/ui-egui/assets" sources.uiAssets}
 
-  postConfigure = ''
-    # Prevent `package-installer.js` from trying to update npm dependencies
-    touch -r frontend/package-lock.json -d '+1 year' frontend/node_modules/.install-timestamp
+    # fetchCargoVendor keeps only the crate's own directory, but fastnoise-lite
+    # build script needs this file from elsewhere in the repository.
+    # https://github.com/Keavon/FastNoiseLite/blob/26c1ac62e124d68ff970c2423dcda2ef24344060/Rust/build.rs#L1-L12
+    cp ${finalAttrs.cargoDeps.vendorStaging}/git/*/WGSL/FastNoiseLite.wgsl $cargoDepsCopy/*/fastnoise-lite-*/
   '';
 
-  env.CEF_PATH = cefPath;
-  env.GRAPHITE_GIT_COMMIT_HASH = finalAttrs.src.rev;
+  env.GRAPHITE_GIT_COMMIT_HASH = sources.rev;
 
   buildPhase = ''
     runHook preBuild
@@ -138,25 +102,21 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/bin
-    cp ./target/release/graphite $out/bin/
+    app_id=art.graphite.Graphite
 
-    mkdir -p $out/share/applications
-    cp $src/desktop/assets/*.desktop $out/share/applications/
+    install -Dm755 target/release/graphite -t $out/bin
 
-    mkdir -p $out/share/icons/hicolor/scalable/apps
-    cp ${branding}/app-icons/graphite.svg $out/share/icons/hicolor/scalable/apps/art.graphite.Graphite.svg
+    install -Dm644 desktop/assets/$app_id.desktop -t $out/share/applications
+    install -Dm644 desktop/assets/$app_id.xml -t $out/share/mime/packages
+
+    install -Dm644 branding/app-icons/graphite-linux.svg $out/share/icons/hicolor/scalable/apps/$app_id.svg
+    install -Dm644 branding/file-icons/graphite-document.svg $out/share/icons/hicolor/scalable/mimetypes/$app_id.document.svg
 
     runHook postInstall
   '';
 
   postFixup = ''
-    patchelf \
-      --set-rpath "${lib.makeLibraryPath libraries}:${cefPath}" \
-      --add-needed libGL.so \
-      --add-needed libEGL.so \
-      $out/bin/graphite
-
+    patchelf --add-rpath "${lib.makeLibraryPath dlopenLibraries}" $out/bin/graphite
     remove-references-to -t ${rustc} $out/bin/graphite
   '';
 
@@ -167,6 +127,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Open source vector graphics editor and procedural design engine";
     homepage = "https://graphite.art";
+    changelog = "https://github.com/GraphiteEditor/Graphite/releases/tag/v${finalAttrs.version}";
     mainProgram = "graphite";
     longDescription = ''
       Graphite is an open source vector graphics editor and procedural design engine.
diff --git a/pkgs/by-name/gr/graphite/sources.json b/pkgs/by-name/gr/graphite/sources.json
new file mode 100644
index 000000000000..128924bb6d31
--- /dev/null
+++ b/pkgs/by-name/gr/graphite/sources.json
@@ -0,0 +1,23 @@
+{
+  "rev": "77734527d02c67c4b0c9d88f8a553ef12b1886d4",
+  "branding": [
+    {
+      "url": "https://github.com/Keavon/graphite-branded-assets/archive/778d818375e21232c360ef634a0bc14dd1f43559.tar.gz",
+      "hash": "sha256-wdlDrxcNFJt2fGDfLkuAEM7gDWgcBFPJRb4jYs6fz7M="
+    }
+  ],
+  "uiAssets": [
+    {
+      "url": "https://registry.npmjs.org/source-sans-pro/-/source-sans-pro-2.45.0.tgz",
+      "hash": "sha256-1ik5MAfBEYYclJn7/Mrut06CLF0dUnb0b2PfEeNMbvg="
+    },
+    {
+      "url": "https://registry.npmjs.org/source-code-pro/-/source-code-pro-2.42.0.tgz",
+      "hash": "sha256-UfiY4HEsXxs/WDtjyat9Udqqm64dTI3GPcKktqcteuQ="
+    },
+    {
+      "url": "https://registry.npmjs.org/@fontsource/stix-two-math/-/stix-two-math-5.3.0.tgz",
+      "hash": "sha256-lI3htUcPu9dF/tvmE1eXRU/oM9lP7sxvIHPNdx/i9f0="
+    }
+  ]
+}
diff --git a/pkgs/by-name/gr/graphite/update.nu b/pkgs/by-name/gr/graphite/update.nu
index 4b047132184e..837a06c3c142 100755
--- a/pkgs/by-name/gr/graphite/update.nu
+++ b/pkgs/by-name/gr/graphite/update.nu
@@ -1,17 +1,29 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i nu -p nushell nix-update curl common-updater-scripts nix
+#!nix-shell -i nu -p nushell nix-update nix
 
-^nix-update graphite --version=branch --version-regex '(0-unstable-.*)'
+def archives [rev: string, lock: string] {
+  http get --raw $"https://raw.githubusercontent.com/GraphiteEditor/Graphite/($rev)/($lock)"
+  | lines
+  | where $it != ""
+  | chunks 2
+  | each {|archive|
+    {
+      url: $archive.0
+      hash: (^nix hash convert --hash-algo sha256 --to sri $archive.1 | str trim)
+    }
+  }
+}
 
-let pkg = "./pkgs/by-name/gr/graphite/package.nix"
-let rev = open $pkg | lines | where ($it | str contains 'rev = "') | first | str trim | parse 'rev = "{rev}";' | get 0.rev
+^nix-update graphite
 
-let branding = http get $"https://raw.githubusercontent.com/GraphiteEditor/Graphite/($rev)/.branding" | lines
-let branding_url = $branding | get 0
-let branding_rev = $branding_url | path basename | str replace ".tar.gz" ""
-let branding_hash = ^nix store prefetch-file --hash-type sha256 --unpack $branding_url --json | from json | get hash
+let version = ^nix-instantiate --eval --raw --attr graphite.version
+let rev = http get $"https://api.github.com/repos/GraphiteEditor/Graphite/commits/v($version)" | get sha
 
-open $pkg
-| str replace --regex 'brandingRev = "[^"]*"' $'brandingRev = "($branding_rev)"'
-| str replace --regex 'brandingHash = "[^"]*"' $'brandingHash = "($branding_hash)"'
-| save --force $pkg
+{
+  rev: $rev
+  branding: (archives $rev ".branding")
+  uiAssets: (archives $rev "desktop/ui-egui/.assets")
+}
+| to json --indent 2
+| $in + "\n"
+| save --force ./pkgs/by-name/gr/graphite/sources.json
