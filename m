From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pinchflat: drop
Date: Sat, 19 Dec 2026 04:18:15 +0000
Message-ID: <604511.patch.81857aaf8c62@nixpkgs.nixlore.dev>
In-Reply-To: <604511@nixpkgs.nixlore.dev>
References: <604511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604511/commits/81857aaf8c62dc9695362fbcafef82317726ce1e
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219041815.EIL-gKTxyv4tt5bMt4T0U2uCNWkrrd7c02kHoKD2Ph4@z>

Assisted-By: OpenAI GPT-6.3 Astra in pi/1.10.0
---
 doc/languages-frameworks/beam.section.md |  2 +-
 pkgs/by-name/pi/pinchflat/package.nix    | 96 ------------------------
 pkgs/top-level/aliases.nix               |  1 +
 3 files changed, 2 insertions(+), 97 deletions(-)
 delete mode 100644 pkgs/by-name/pi/pinchflat/package.nix

diff --git a/doc/languages-frameworks/beam.section.md b/doc/languages-frameworks/beam.section.md
index 23459e731ca0..6a151ff9ffa3 100644
--- a/doc/languages-frameworks/beam.section.md
+++ b/doc/languages-frameworks/beam.section.md
@@ -121,7 +121,7 @@ There are 3 steps: frontend dependencies (javascript), backend dependencies (eli
 
 ##### mixRelease - Frontend dependencies (javascript) {#mix-release-javascript-deps}
 
-For phoenix projects, inside of Nixpkgs you can either use `fetchYarnDeps` or `buildNpmPackage`. An example with `buildNpmPackage` can be found [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/pl/plausible/package.nix), and an example with `fetchYarnDeps` can be found [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/pi/pinchflat/package.nix).
+For phoenix projects, inside of Nixpkgs you can either use `fetchYarnDeps` or `buildNpmPackage`. An example with `buildNpmPackage` can be found [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/pl/plausible/package.nix), and an example with `fetchYarnDeps` can be found [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/pi/pinchflat-ngx/package.nix).
 
 ##### mixRelease - backend dependencies (mix) {#mix-release-mix-deps}
 
diff --git a/pkgs/by-name/pi/pinchflat/package.nix b/pkgs/by-name/pi/pinchflat/package.nix
deleted file mode 100644
index e509ac90ef0d..000000000000
--- a/pkgs/by-name/pi/pinchflat/package.nix
+++ /dev/null
@@ -1,96 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  fetchYarnDeps,
-  beamPackages,
-  sqlite,
-  yarn,
-  nodejs,
-  esbuild,
-  tailwindcss,
-  fixup-yarn-lock,
-  apprise,
-  nix-update-script,
-  yt-dlp,
-}:
-beamPackages.mixRelease rec {
-  pname = "pinchflat";
-  version = "2025.9.26";
-  src = fetchFromGitHub {
-    owner = "kieraneglin";
-    repo = "pinchflat";
-    rev = "v${version}";
-    hash = "sha256-45lw/48WTlfwTMWsCryNY3g3W9Ff31vMvw0W9znAJGk=";
-
-  };
-
-  # force compile exqlite using our version
-  env = {
-    EXQLITE_USE_SYSTEM = "1";
-    EXQLITE_SYSTEM_CFLAGS = "-I${sqlite.dev}/include";
-    EXQLITE_SYSTEM_LDFLAGS = "-L${sqlite.out}/lib -lsqlite3";
-  };
-
-  mixFodDeps = beamPackages.fetchMixDeps {
-    pname = "mix-deps-${pname}";
-    inherit src version;
-    hash = "sha256-7zLlOzBJcvookYX/4SNC0O1Yr62LIKH9R8rONl3diSs=";
-  };
-  removeCookie = false;
-
-  yarnOfflineCache = fetchYarnDeps {
-    yarnLock = "${src}/assets/yarn.lock";
-    sha256 = "sha256-xJL+qcohtu+OmZ31E1QU9uqBWAFGejKIO3XRd+R6z/4=";
-  };
-
-  nativeBuildInputs = [
-    fixup-yarn-lock
-    tailwindcss
-    yarn
-  ];
-  buildInputs = [ nodejs ];
-
-  postBuild = ''
-    export HOME=$PWD
-    fixup-yarn-lock ~/assets/yarn.lock
-    yarn --cwd assets config --offline set yarn-offline-mirror $yarnOfflineCache
-    yarn --cwd assets install --offline --frozen-lockfile --ignore-engines --ignore-scripts --no-progress
-    patchShebangs ~/assets/node_modules
-
-    # phoenixframework expects platform-specific tailwind/esbuild binaries in a specific location:
-    # tailwind: https://github.com/phoenixframework/tailwind/blob/194ab0f979782e4ccf2fe796042bf8e20967df93/lib/tailwind.ex#L243-L251
-    for target in linux-x64 linux-arm64 macos-x64 macos-arm64; do
-      ln -s "${tailwindcss}/bin/tailwindcss" "_build/tailwind-$target"
-    done
-
-    # esbuild: https://github.com/phoenixframework/esbuild/blob/v0.10.0/lib/esbuild.ex#L270-L300
-    for target in linux-x64 linux-arm64 darwin-x64 darwin-arm64; do
-      ln -s "${esbuild}/bin/esbuild" "_build/esbuild-$target"
-    done
-
-    mix do deps.loadpaths --no-deps-check, tailwind default --minify + esbuild default --minify + phx.digest
-  '';
-  postInstall = ''
-    wrapProgram $out/bin/pinchflat --prefix PATH : ${
-      lib.makeBinPath [
-        apprise
-        yt-dlp
-      ]
-    }
-  '';
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Your next YouTube media manager";
-    homepage = "https://github.com/kieraneglin/pinchflat";
-    changelog = "https://github.com/kieraneglin/pinchflat/releases/tag/v${version}";
-    license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ charludo ];
-    platforms = lib.platforms.unix;
-    mainProgram = "pinchflat";
-    knownVulnerabilities = [
-      "multiple CVEs in dependencies. consider `pinchflat-ngx` fork as an alternative"
-    ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index a9f9f2667d28..b1bbbdf487b8 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2296,6 +2296,7 @@ mapAliases {
   pidgin-xmpp-receipts = throw "'pidgin-xmpp-receipts' has been renamed to/replaced by 'pidginPackages.pidgin-xmpp-receipts'"; # Converted to throw 2025-10-27
   pidginPackages = throw "'pidginPackages' has been removed, as Pidgin 2 has been removed"; # Added 2026-10-24
   pilipalax = throw "'pilipalax' has been removed from nixpkgs due to it not being maintained"; # Added 2025-07-25
+  pinchflat = throw "'pinchflat' has been removed because it is unmaintained upstream. Use 'pinchflat-ngx' instead."; # Added 2026-12-18
   pinecone = throw "'pinecone' has been removed, as it is unmaintained and obsolete"; # Added 2026-03-31
   pinentry = throw "'pinentry' has been removed. Pick an appropriate variant like 'pinentry-curses' or 'pinentry-gnome3'"; # Converted to throw 2025-10-26
   pinentry-gtk2 = throw "'pinentry-gtk2' has been removed as it depended on the deprecated GTK2 engine, use pinentry-gnome3 instead."; # Added 2026-08-12
