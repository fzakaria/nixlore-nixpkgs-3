From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cartes: init at 3-unstable-2026-12-15
Date: Tue, 15 Dec 2026 15:35:58 +0000
Message-ID: <602816.patch.8fba7c792e79@nixpkgs.nixlore.dev>
In-Reply-To: <602816@nixpkgs.nixlore.dev>
References: <602816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602816/commits/8fba7c792e79f1a23cc8aaf71a54004885d6cc06
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215153558.hZfuYecIzxv18jlQCNiGfIc7b1FPlkKK-o6DdE66MBY@z>

Based on: https://github.com/ngi-nix/ngipkgs/pull/1894

Co-authored-by: eljamm <fedi.jamoussi@protonmail.ch>
Assisted-By: `DeepSeek V4.1 Flash 1214`
---
 .../ca/cartes/osmand-icons/default.nix        |  68 +++++
 .../osmand-icons/use-prefetched-osmand.patch  |  58 +++++
 pkgs/by-name/ca/cartes/package.nix            | 232 ++++++++++++++++++
 .../by-name/ca/cartes/transport-sitemap.patch |  25 ++
 4 files changed, 383 insertions(+)
 create mode 100644 pkgs/by-name/ca/cartes/osmand-icons/default.nix
 create mode 100644 pkgs/by-name/ca/cartes/osmand-icons/use-prefetched-osmand.patch
 create mode 100644 pkgs/by-name/ca/cartes/package.nix
 create mode 100644 pkgs/by-name/ca/cartes/transport-sitemap.patch

diff --git a/pkgs/by-name/ca/cartes/osmand-icons/default.nix b/pkgs/by-name/ca/cartes/osmand-icons/default.nix
new file mode 100644
index 000000000000..f30e328db2f4
--- /dev/null
+++ b/pkgs/by-name/ca/cartes/osmand-icons/default.nix
@@ -0,0 +1,68 @@
+{
+  deno,
+  fetchFromCodeberg,
+  fetchFromGitHub,
+  fetchurl,
+  stdenvNoCC,
+}:
+
+# TODO: update with cartes
+
+let
+  osmandResources = fetchFromGitHub {
+    owner = "osmandapp";
+    repo = "OsmAnd-resources";
+    rev = "8c50e17d79910c60dfcd7a037526a7c0a948ad0f";
+    hash = "sha256-/f5VqqLaiGqGRwDQzztyv5CTZxeiy1QUoLaU/7ofZZw=";
+  };
+
+  # The script imports this module from deno.land.
+  denoBash = fetchurl {
+    name = "bash.ts";
+    url = "https://raw.githubusercontent.com/justinawrey/bash/refs/tags/0.2.0/mod.ts";
+    hash = "sha256-rPyhsPAkmH8V/xz0etN6SkoMU/QHW2L9lOuRkV30aCM=";
+  };
+in
+
+stdenvNoCC.mkDerivation {
+  name = "cartes-osmand-icons";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromCodeberg {
+    owner = "cartes";
+    repo = "serveur";
+    rev = "d1c413b6f09ebd96159e244831fa759440084667";
+    hash = "sha256-6UD7oel8w7Itd0n18eG9zEw7ZSUh432G230DeSfQ7rU=";
+  };
+
+  patches = [
+    ./use-prefetched-osmand.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace osm/fetchOsmandIcons.ts \
+      --replace-fail 'https://deno.land/x/bash/mod.ts' '${denoBash}'
+  '';
+
+  nativeBuildInputs = [ deno ];
+
+  env.NIX_OSMAND_RESOURCES = osmandResources;
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    export DENO_DIR=$(mktemp -d)
+    deno run --allow-env --allow-read --allow-write --allow-run \
+      osm/fetchOsmandIcons.ts
+
+    mkdir -p $out
+    cp osm/osmandIcons.json $out/osmAndIcons.json
+    cp -r osmand-icons $out/osmand-icons
+
+    runHook postInstall
+  '';
+}
diff --git a/pkgs/by-name/ca/cartes/osmand-icons/use-prefetched-osmand.patch b/pkgs/by-name/ca/cartes/osmand-icons/use-prefetched-osmand.patch
new file mode 100644
index 000000000000..703f46574477
--- /dev/null
+++ b/pkgs/by-name/ca/cartes/osmand-icons/use-prefetched-osmand.patch
@@ -0,0 +1,58 @@
+--- a/osm/fetchOsmandIcons.ts
++++ b/osm/fetchOsmandIcons.ts
+@@ -17,18 +17,17 @@
+ 
+ import { bash, BashError } from 'https://deno.land/x/bash/mod.ts'
+ 
+-const downloadCommand = `curl -L https://github.com/osmandapp/OsmAnd-resources/tarball/master/ > osmand-resources.tar.gz`
++const osmandResources = Deno.env.get('NIX_OSMAND_RESOURCES')
++
++if (!osmandResources) {
++  console.error('NIX_OSMAND_RESOURCES must point at an OsmAnd-resources checkout')
++  Deno.exit(1)
++}
+ 
+ try {
+-  console.log('Will download Github folder as tarball')
+-  const tarball = await bash(downloadCommand)
+-  console.log('Github folder download as tarball')
+-  const extract = await bash(
+-    `rm -rf osmand-icons && mkdir osmand-icons && tar -xzvf osmand-resources.tar.gz -C osmand-icons --strip-components=1 --wildcards osman*/icons/svg/`,
++  await bash(
++    `rm -rf osmand-icons && mkdir -p osmand-icons/icons && cp -r ${osmandResources}/icons/svg osmand-icons/icons/svg`,
+   )
+-
+-  const newLastUpdateDate = new Date().toISOString().split('T')[0]
+-  await bash(`echo "${newLastUpdateDate}" > osmand-icons/last-update-date.txt`)
+ } catch (error) {
+   if (error instanceof BashError) {
+     console.error(error.message)
+@@ -36,10 +35,9 @@
+ }
+ 
+ // This scripts relies on this file that contains all icon names
+-const req = await fetch(
+-  'https://raw.githubusercontent.com/osmandapp/OsmAnd-resources/master/icons/tools/sortfiles.sh',
++const text = await Deno.readTextFile(
++  osmandResources + '/icons/tools/sortfiles.sh',
+ )
+-const text = await req.text()
+ 
+ const results = text
+   .split('\n')
+@@ -49,11 +47,10 @@
+ 
+ let iconDirectories
+ try {
+-  iconDirectories = await listDirectory(
+-    'osmandapp',
+-    'OsmAnd-resources',
+-    'icons/svg',
+-  )
++  iconDirectories = []
++  for await (const entry of Deno.readDir('osmand-icons/icons/svg')) {
++    if (entry.isDirectory) iconDirectories.push(entry.name)
++  }
+ } catch (error) {
+   console.error(
+     'Could not list OsmAnd icon directories, osmandIcons.json is left unchanged:',
diff --git a/pkgs/by-name/ca/cartes/package.nix b/pkgs/by-name/ca/cartes/package.nix
new file mode 100644
index 000000000000..5132b21c464b
--- /dev/null
+++ b/pkgs/by-name/ca/cartes/package.nix
@@ -0,0 +1,232 @@
+{
+  lib,
+  stdenv,
+  callPackage,
+  fetchFromCodeberg,
+  writableTmpDirAsHomeHook,
+  nix-update-script,
+  bun,
+  makeWrapper,
+  nodejs_26,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "cartes";
+  version = "3-unstable-2026-12-15";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromCodeberg {
+    owner = "cartes";
+    repo = "web";
+    rev = "1372d1f27b1f0e21ff4edffdec3f9e2b9ebb564a";
+    hash = "sha256-UthpZAdP3R2oJUKA3fhLCkhS8YXPObvC6cjZdRAFAHU=";
+    postCheckout = ''
+      pushd $out
+      git log -1 --format=%cs > last-update-date.txt
+      popd
+    '';
+  };
+
+  patches = [
+    # Building the transport sitemap requires a GTFS server, which we can't
+    # connect to from the sandbox. Instead, defer generation to runtime at the
+    # cost of caching and handle fetch failure.
+    ./transport-sitemap.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace lib/writeBuildInfo.ts \
+      --replace-fail \
+        "execSync('git rev-parse --short HEAD').toString().trim()" \
+        "'${finalAttrs.src.rev}'" \
+      --replace-fail \
+        "execSync('git log -1 --pretty=%B').toString().trim()" \
+        "'Cartes ${finalAttrs.version}'"
+
+    # Use pinned OsmAnd icons from ./osmand-icons instead of fetching it
+    # from the cartes server, which is not reproducible.
+    substituteInPlace app/icons/Icons.tsx \
+      --replace-fail \
+        'export const osmAndIconsUrlBase = `''${gtfsServerUrl}/osmand-icons/icons/svg/`' \
+        "export const osmAndIconsUrlBase = '/osmand-icons/icons/svg/'"
+
+    # This file is required at build time. Normally, it would be generated by
+    # the `postinstall` script which would download issues from the cartes repo.
+    # Since we can't do that inside the sandbox, we're passing a stub, instead.
+    echo '[]' > lib/issues.json
+
+    # Upstream enables search engine indexing in production and hardcodes it to
+    # `cartes.app`, which currently can't be changed. We don't want to index
+    # local instances as this domain.
+    substituteInPlace app/sitemap.ts \
+      --replace-fail \
+        "if (process.env.NODE_ENV === 'production') {" \
+        "if (process.env.CARTES_INDEXNOW === '1') {"
+
+    # The same RSS feed is generated during the build and at runtime. Here, we
+    # guard the latter so it doesn't fail as it tries to write to the read-only
+    # Nix store.
+    substituteInPlace lib/rss.ts \
+      --replace-fail \
+        "writeFileSync('./.next/static/feed.xml', body)" \
+        "try { writeFileSync('./.next/static/feed.xml', body) } catch {}"
+
+    # Source maps are public, bloat the output and leak the absolute build
+    # directory (/build/source) into the store.
+    substituteInPlace next.config.mjs \
+      --replace-fail \
+        "productionBrowserSourceMaps: true," \
+        "productionBrowserSourceMaps: false,"
+  '';
+
+  nativeBuildInputs = [
+    bun
+    makeWrapper
+    nodejs_26
+  ];
+
+  postConfigure = ''
+    cp -r ${finalAttrs.passthru.bunDeps}/node_modules .
+    patchShebangs node_modules
+
+    # Patch next.js file-system-cache to use CARTES_CACHE_DIR
+    substituteInPlace node_modules/next/dist/server/image-optimizer.js \
+      --replace-fail \
+        "this.cacheDir = (0, _path.join)(/* turbopackIgnore: true */ distDir, 'cache', 'images');" \
+        "this.cacheDir = process.env.CARTES_CACHE_DIR ? _path.join(process.env.CARTES_CACHE_DIR, 'images') : (0, _path.join)(distDir, 'cache', 'images');"
+    substituteInPlace node_modules/next/dist/server/lib/incremental-cache/file-system-cache.js \
+      --replace-fail \
+        "rootDir = _path.default.join(this.serverDistDir, '..', 'cache', 'fetch-cache');" \
+        "rootDir = process.env.CARTES_CACHE_DIR ? _path.default.join(process.env.CARTES_CACHE_DIR, 'fetch-cache') : _path.default.join(this.serverDistDir, '..', 'cache', 'fetch-cache');"
+
+    cp ${finalAttrs.passthru.osmand-icons}/osmAndIcons.json public/icons/osmAndIcons.json
+    cp -r ${finalAttrs.passthru.osmand-icons}/osmand-icons public/osmand-icons
+    chmod u+w public/osmand-icons
+    cp last-update-date.txt public/osmand-icons/last-update-date.txt
+
+    bun run pack-icons
+    bun run add-panoramax-lib
+    bun run update-maplibre-worker
+
+    cp node_modules/browser-image-compression/dist/browser-image-compression.js \
+      public/lib/browser-image-compression.js
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    bun run lib/writeBuildInfo.ts
+    bun run copy-automerge-wasm
+    bun run lingui:compile
+    node node_modules/next/dist/bin/next build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/cartes
+    cp -R . $out/lib/cartes/
+
+    # Turbopack's build cache is ~260 MiB and is useless at runtime.
+    # Next creates the cache dirs it needs under CARTES_CACHE_DIR.
+    rm -rf $out/lib/cartes/.next/cache
+
+    mkdir -p $out/bin
+    makeWrapper $out/lib/cartes/node_modules/.bin/next $out/bin/cartes \
+      --add-flag start \
+      --chdir $out/lib/cartes \
+      --run 'cache="''${XDG_CACHE_HOME:-$HOME/.cache}/cartes"; mkdir -p "$cache"; export CARTES_CACHE_DIR="$cache"'
+
+    runHook postInstall
+  '';
+
+  env = {
+    NEXT_TELEMETRY_DISABLED = "1";
+  };
+
+  passthru = {
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version=branch"
+        "--subpackage=bunDeps"
+      ];
+    };
+
+    # These are normally produced by the `postinstall` scripts, which are
+    # disabled in the bunDeps FOD since they're not reproducible.
+    osmand-icons = callPackage ./osmand-icons { };
+
+    # Adapted from: pkgs/by-name/de/degit/package.nix
+    bunDeps = stdenv.mkDerivation {
+      name = "${finalAttrs.pname}-bun-deps";
+      inherit (finalAttrs) version src;
+
+      __structuredAttrs = true;
+      strictDeps = true;
+
+      impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [
+        "GIT_PROXY_COMMAND"
+        "SOCKS_SERVER"
+      ];
+
+      nativeBuildInputs = [
+        bun
+        writableTmpDirAsHomeHook
+      ];
+
+      dontConfigure = true;
+
+      buildPhase = ''
+        runHook preBuild
+
+        export BUN_INSTALL_CACHE_DIR=$(mktemp -d)
+        # https://bun.com/docs/pm/cli/install#configuring-with-environment-variables
+
+        # Bun always tries to use the fastest available installation method for
+        # the target platform. On macOS, that’s clonefile and on Linux, that’s
+        # hardlink.
+        bun install \
+          --backend=copyfile \
+          --cpu="*" \
+          --frozen-lockfile \
+          --ignore-scripts \
+          --no-progress \
+          --os="*"
+
+        runHook postBuild
+      '';
+
+      installPhase = ''
+        runHook preInstall
+
+        mkdir -p $out
+        find . -type d -name node_modules -exec cp -R --parents {} $out \;
+
+        runHook postInstall
+      '';
+
+      dontFixup = true;
+
+      outputHash = "sha256-V2tIRDIRY8la8741Eo8DoZsD2Lw02DW2y1cvZP53/mo=";
+      outputHashAlgo = "sha256";
+      outputHashMode = "recursive";
+    };
+  };
+
+  meta = {
+    description = "Web mapping application with transit support";
+    homepage = "https://cartes.app/";
+    downloadPage = "https://codeberg.org/cartes/web";
+    mainProgram = "cartes";
+    license = lib.licenses.agpl3Plus;
+    platforms = bun.meta.platforms;
+    maintainers = with lib.maintainers; [ ];
+    teams = with lib.teams; [
+      geospatial
+      ngi
+    ];
+  };
+})
diff --git a/pkgs/by-name/ca/cartes/transport-sitemap.patch b/pkgs/by-name/ca/cartes/transport-sitemap.patch
new file mode 100644
index 000000000000..5f14ea1c1fed
--- /dev/null
+++ b/pkgs/by-name/ca/cartes/transport-sitemap.patch
@@ -0,0 +1,25 @@
+--- a/app/transport/sitemap.ts
++++ b/app/transport/sitemap.ts
+@@ -6,12 +6,18 @@
+ // Sitemap dédié aux transports : les pages réseau (?reseau=) et les vues
+ // ligne (?reseau=&ligne=), triées par URL. Séparé du sitemap racine pour
+ // garder /sitemap.xml léger ; le racine référence ce fichier.
+-export const revalidate = 3600
++export const dynamic = 'force-dynamic'
+ 
+ export default async function sitemap(): Promise<MetadataRoute.Sitemap> {
+-	const agenciesRequest = await fetch(gtfsServerUrl + '/agencyAttributes', {
+-		next: { revalidate: 86400 },
+-	})
++	let agenciesRequest
++	try {
++		agenciesRequest = await fetch(gtfsServerUrl + '/agencyAttributes', {
++			next: { revalidate: 86400 },
++		})
++	} catch (e) {
++		console.error('Transport sitemap: agencyAttributes fetch failed', e)
++		return []
++	}
+ 	if (!agenciesRequest.ok) {
+ 		console.error(
+ 			'Transport sitemap: agencyAttributes failed, status',
