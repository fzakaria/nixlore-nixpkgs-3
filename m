From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cartes: init at 3-unstable-2026-12-15
Date: Tue, 29 Dec 2026 16:43:27 +0000
Message-ID: <602816.c8192671265@nixpkgs.nixlore.dev>
In-Reply-To: <602816@nixpkgs.nixlore.dev>
References: <602816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602816#issuecomment-8192671265
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `npb` result for [#602816](https://github.com/NixOS/nixpkgs/pull/602816)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/52563626625/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 931b2a18dc6f17bed84adbfc8945e13918635073 → 931b2a18dc6f17bed84adbfc8945e13918635073\* (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base 931b2a18dc6f17bed84adbfc8945e13918635073 --head 931b2a18dc6f17bed84adbfc8945e13918635073 --patch /dev/stdin <<'PATCH'
diff --git a/pkgs/by-name/ca/cartes/manifest-dynamic.patch b/pkgs/by-name/ca/cartes/manifest-dynamic.patch
new file mode 100644
index 0000000000000000000000000000000000000000..1eb9388ee66f21c182bffcb0eadb7b1397f72c39
--- /dev/null
+++ b/pkgs/by-name/ca/cartes/manifest-dynamic.patch
@@ -0,0 +1,11 @@
+--- a/app/manifest.ts
++++ b/app/manifest.ts
+@@ -1,6 +1,8 @@
+ import { MetadataRoute } from 'next'
+ import { getFetchUrlBase } from './serverUrls'
+ 
++export const dynamic = 'force-dynamic'
++
+ // TODO: should we i18n the manifest?
+ export default function manifest(): MetadataRoute.Manifest {
+ 	return {
diff --git a/pkgs/by-name/ca/cartes/osmand-icons/default.nix b/pkgs/by-name/ca/cartes/osmand-icons/default.nix
new file mode 100644
index 0000000000000000000000000000000000000000..f30e328db2f4160899369dd360787169a164a0da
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
index 0000000000000000000000000000000000000000..703f46574477032bae956f1b08d2915ab4a87e2e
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
index 0000000000000000000000000000000000000000..4a058d72b4806d61a2d8254b9c2859b96e9e238b
--- /dev/null
+++ b/pkgs/by-name/ca/cartes/package.nix
@@ -0,0 +1,245 @@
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
+    # Building the transport sitemap needs a GTFS server, which the sandbox
+    # cannot reach. The patch generates the sitemap at runtime instead. This
+    # loses caching, and the patch handles fetch failures.
+    ./transport-sitemap.patch
+
+    # Upstream builds the public app URL from NEXT_PUBLIC_DOMAIN or its
+    # deployment platform's host variables, and falls back to
+    # http://localhost:8080 when none are set.
+    #
+    # The patch returns CARTES_PUBLIC_URL at runtime when set, or the browser
+    # origin on the client, before that fallback.
+    ./public-url.patch
+
+    # Next prerenders the web manifest by default, which embeds the build-time
+    # public URL in the output. The patch makes the manifest dynamic so each
+    # request uses CARTES_PUBLIC_URL.
+    ./manifest-dynamic.patch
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
+    # Use pinned OsmAnd icons from ./osmand-icons instead of fetching them from
+    # the cartes server, because that fetch is not reproducible.
+    substituteInPlace app/icons/Icons.tsx \
+      --replace-fail \
+        'export const osmAndIconsUrlBase = `''${gtfsServerUrl}/osmand-icons/icons/svg/`' \
+        "export const osmAndIconsUrlBase = '/osmand-icons/icons/svg/'"
+
+    # The build requires this file. The `postinstall` script normally downloads
+    # issues from the cartes repo to generate it. The sandbox has no network
+    # access, so the patch writes an empty JSON array.
+    echo '[]' > lib/issues.json
+
+    # Upstream enables search engine indexing in production and hardcodes
+    # `cartes.app` as the domain. The patch requires CARTES_INDEXNOW=1 to
+    # enable indexing, so local instances are not indexed as `cartes.app`.
+    substituteInPlace app/sitemap.ts \
+      --replace-fail \
+        "if (process.env.NODE_ENV === 'production') {" \
+        "if (process.env.CARTES_INDEXNOW === '1') {"
+
+    # The build and runtime both generate the same RSS feed. At runtime,
+    # `writeFileSync` writes to the read-only Nix store (which fails),
+    # and this patch catches that failure.
+    substituteInPlace lib/rss.ts \
+      --replace-fail \
+        "writeFileSync('./.next/static/feed.xml', body)" \
+        "try { writeFileSync('./.next/static/feed.xml', body) } catch {}"
+
+    # Source maps are public and bloat the output. They also expose the
+    # absolute build directory path `/build/source` in the store.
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
+    # The Turbopack build cache is about 260 MiB and runtime does not use it.
+    # Next creates the cache directories it needs under CARTES_CACHE_DIR.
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
+    # The `postinstall` scripts normally produce these icons, but the `bunDeps`
+    # FOD disables scripts because they're not reproducible.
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
+    maintainers = [ ];
+    teams = with lib.teams; [
+      geospatial
+      ngi
+    ];
+  };
+})
diff --git a/pkgs/by-name/ca/cartes/public-url.patch b/pkgs/by-name/ca/cartes/public-url.patch
new file mode 100644
index 0000000000000000000000000000000000000000..d15a814823a2deee65ea69ec8755a620a1ecfa7a
--- /dev/null
+++ b/pkgs/by-name/ca/cartes/public-url.patch
@@ -0,0 +1,13 @@
+--- a/app/serverUrls.ts
++++ b/app/serverUrls.ts
+@@ -91,6 +91,10 @@
+ 
+ //function to calculate the URL of the server at which retrieve icons, fonts, glyphs, etc
+ export const getFetchUrlBase = () => {
++	const publicUrl = process.env.CARTES_PUBLIC_URL
++	if (publicUrl) return publicUrl
++
++	if (typeof window !== 'undefined') return window.location.origin
+ 	// In dev, this function will return localhost (devHostname)
+ 	// If you need something else (test on mobile, server on another computer, ...)
+ 	// you can force the url of the server by uncommenting this line
diff --git a/pkgs/by-name/ca/cartes/transport-sitemap.patch b/pkgs/by-name/ca/cartes/transport-sitemap.patch
new file mode 100644
index 0000000000000000000000000000000000000000..5f14ea1c1fed089aa08da69e5e686f7ea5b621fc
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
PATCH
```
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

---
### `aarch64-linux`

➖ → ✅ · 1 package
- `cartes`

---

---
### `x86_64-linux`

➖ → ✅ · 1 package
- `cartes`
