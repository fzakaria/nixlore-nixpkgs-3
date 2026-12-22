From: "Emanuele \"Lele\" Calo" <emanuele.lele.calo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ratspeak: reuse ratspeak-core sources, update both from the pin file
Date: Tue, 22 Dec 2026 16:55:23 +0000
Message-ID: <606033.patch.8235df553873@nixpkgs.nixlore.dev>
In-Reply-To: <606033@nixpkgs.nixlore.dev>
References: <606033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606033/commits/8235df55387335c52e0fa61f178179072bc4ad71
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Take ratspeak-core and the protocol crates from ratspeak-core.host.srcs
so the pins live in one place.

Drop withExperimentalVoice: the 2.x app has no cargo features and no
longer links rsLXST. Voice is selected on ratspeak-core. The app itself
is under the Reticulum License only.

Run the standalone_lock tests by providing python3 instead of skipping
them, and start Ratspeak Core from PATH only.

The update script reads release/dependency-set.json at the Ratspeak
release tag and updates both packages, the protocol crate release tags
(verified against the listed commits) and the three cargo hashes
together. RATSPEAK_TAG is kept in the pure shell so a specific release
can be requested.
---
 pkgs/by-name/ra/ratspeak/package.nix |  64 +++-----------
 pkgs/by-name/ra/ratspeak/update.sh   | 125 ++++++++++++++++++---------
 2 files changed, 94 insertions(+), 95 deletions(-)

diff --git a/pkgs/by-name/ra/ratspeak/package.nix b/pkgs/by-name/ra/ratspeak/package.nix
index 894cb2c5a78b..4a4ba45c78d8 100644
--- a/pkgs/by-name/ra/ratspeak/package.nix
+++ b/pkgs/by-name/ra/ratspeak/package.nix
@@ -18,8 +18,7 @@
   wrapGAppsHook4,
   sqlite,
   ratspeak-core,
-  # rsLXST is an optional, experimental dependency
-  withExperimentalVoice ? true,
+  python3,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -35,43 +34,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
       tag = "v${finalAttrs.version}";
       hash = "sha256-iu5bXZz7j+Vqe1hGJuXtzYUIf0spkvwjb+LGYoEwfjM=";
     })
-    ratspeak-core.src
-    (fetchFromGitHub {
-      name = "rsReticulum";
-      owner = "ratspeak";
-      repo = "rsReticulum";
-      tag = "v1.6.1";
-      hash = "sha256-afrHZuiwCFAuoyyK2NUnzguEsfM2JwuTk85X1gqH+V0=";
-    })
-    (fetchFromGitHub {
-      name = "rsLXMF";
-      owner = "ratspeak";
-      repo = "rsLXMF";
-      tag = "v1.6.1";
-      hash = "sha256-wegrxNlROttMV012thIJLLk+xF03BoMvCjEABZZi0lI=";
-    })
-    (fetchFromGitHub {
-      name = "rsLXST";
-      owner = "ratspeak";
-      repo = "rsLXST";
-      tag = "v0.6.0";
-      hash = "sha256-M9PG5bfrT2GkuHb67O5SETcaJywrkQHgRMGn64UeF6U=";
-    })
-    (fetchFromGitHub {
-      name = "lrgp-rs";
-      owner = "ratspeak";
-      repo = "lrgp-rs";
-      tag = "v0.4.3";
-      hash = "sha256-hfr5tMCtEblL5YM3HerAOyb8v03gEn9hW+SQLtUvVV0=";
-    })
-  ];
+  ]
+  # ratspeak-core and the protocol crates are path dependencies resolved from
+  # sibling checkouts.
+  ++ ratspeak-core.host.srcs;
 
   sourceRoot = "ratspeak";
 
   cargoHash = "sha256-YwrV5Z7tJvSUS0iQ5R8uf4i98gAiPu3pgIje7allWRs=";
   cargoRoot = "src-tauri";
   buildAndTestSubdir = finalAttrs.cargoRoot;
-  buildNoDefaultFeatures = !withExperimentalVoice;
 
   nativeBuildInputs = [
     cargo-tauri.hook
@@ -100,19 +72,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
     bash dashboard/build-css.sh
   '';
 
-  # The tray icon library is dlopened at runtime, not linked.
+  # The tray icon library is dlopened at runtime, not linked. Ratspeak Core is
+  # started from PATH.
   preFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
     gappsWrapperArgs+=(
       --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libayatana-appindicator ]}
       --prefix PATH : ${lib.makeBinPath [ ratspeak-core ]}
-      --set-default RATSPEAK_CORE_APP ${lib.getExe ratspeak-core}
     )
   '';
 
-  checkFlags = [
-    "--skip=standalone_lock::tests::the_own_host_never_starts_on_a_claimed_profile_or_beside_the_service"
-    "--skip=standalone_lock::tests::the_own_hosts_lock_and_the_hand_over_services_exclude_each_other"
-  ];
+  # The standalone_lock tests take the lock from a python3 process.
+  nativeCheckInputs = [ python3 ];
 
   passthru.updateScript = ./update.sh;
 
@@ -120,21 +90,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Reticulum and LXMF client with messaging, file sharing, voice calls and LoRa support";
     homepage = "https://github.com/ratspeak/Ratspeak";
     changelog = "https://github.com/ratspeak/Ratspeak/releases/tag/v${finalAttrs.version}";
-    license =
-      with lib.licenses;
-      # https://github.com/ratspeak/Ratspeak/blob/v1.0.43/NOTICE
-      AND (
-        [
-          # Ratspeak, rsReticulum, rsLXMF
-          reticulum
-          # lrgp-rs
-          mit
-        ]
-        # rsLXST is distributed under a non-free license that only allows
-        # unmodified, non-commercial use with Ratspeak.
-        # https://github.com/ratspeak/rsLXST/blob/ratspeak-v1.0.43/LICENSE
-        ++ lib.optional withExperimentalVoice unfreeRedistributable
-      );
+    license = lib.licenses.reticulum;
     maintainers = with lib.maintainers; [ eldios ];
     platforms = lib.platforms.linux;
     mainProgram = "ratspeak";
diff --git a/pkgs/by-name/ra/ratspeak/update.sh b/pkgs/by-name/ra/ratspeak/update.sh
index f0512006cf3c..a2d65e085404 100755
--- a/pkgs/by-name/ra/ratspeak/update.sh
+++ b/pkgs/by-name/ra/ratspeak/update.sh
@@ -1,34 +1,68 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash --pure --keep GITHUB_TOKEN -p nix git curl cacert jq
+#!nix-shell -i bash --pure --keep GITHUB_TOKEN --keep RATSPEAK_TAG -p nix git curl cacert jq
 
-# Update ratspeak to the latest upstream release tag.
+# Update ratspeak and ratspeak-core to the latest Ratspeak release.
 #
-# Ratspeak resolves its protocol crates from sibling checkouts, so a version
-# bump means updating five pins together: the app tag plus the four sibling
-# revisions current at that tag's date. Requires: curl, jq, nix, sed.
+# release/dependency-set.json at a Ratspeak release tag names the Ratspeak Core
+# release and the protocol crates that release builds from, so both packages and
+# all their pins move together. Every pin is a release tag, checked against the
+# commit in that file.
 set -euo pipefail
 cd "$(dirname "$0")"
 
+app=package.nix
+core=../ratspeak-core/package.nix
+nixpkgs=$(git rev-parse --show-toplevel)
+# Both packages are unfree.
+export NIXPKGS_ALLOW_UNFREE=1
+
 github_api() {
     curl -sfL -H "Accept: application/vnd.github+json" \
         ${GITHUB_TOKEN:+-H "Authorization: Bearer $GITHUB_TOKEN"} \
         "https://api.github.com/$1"
 }
 
-# Works both from the standalone packaging flake and from a nixpkgs checkout.
-build() {
-    if [ -f flake.nix ]; then
-        nix build .#ratspeak
-    else
-        nix-build "$(git rev-parse --show-toplevel)" -A ratspeak --no-out-link
+dependency_set() {
+    curl -sfL "https://raw.githubusercontent.com/ratspeak/$1/$2/release/dependency-set.json"
+}
+
+# Protocol crates, one "name version commit" triple per line.
+sibling_pins() {
+    jq -r '.components[] | select(.id != "ratspeak-core") | "\(.name) \(.version) \(.commit)"' | sort
+}
+
+# Fail unless a tag points at the commit the release was built from.
+check_tag() {
+    local repo=$1 tag=$2 commit=$3 tagged
+    tagged=$(github_api "repos/ratspeak/$repo/commits/$tag" | jq -r .sha || true)
+    if [ "$tagged" != "$commit" ]; then
+        echo "error: $repo $tag is ${tagged:-missing}, the release pins $commit" >&2
+        exit 1
     fi
 }
 
 prefetch() {
-    nix flake prefetch --json "github:ratspeak/$1/$2" | jq -r .hash
+    nix --extra-experimental-features 'nix-command flakes' \
+        flake prefetch --json "github:ratspeak/$1/$2" | jq -r .hash
 }
 
-current=$(sed -nE 's/^ *version = "([^"]+)";$/\1/p' package.nix | head -1)
+# Replace the cargoHash matching a sed pattern with the one its vendor
+# derivation reports. The first build fails on purpose, so it must not trip
+# set -e.
+update_cargo_hash() {
+    local file=$1 pattern=$2 attr=$3 fake log hash
+    fake="sha256-$(printf 'A%.0s' {1..43})="
+    sed -i -E "s|$pattern\".*\";|\1\"$fake\";|" "$file"
+    log=$(nix-build "$nixpkgs" -A "$attr.cargoDeps" --no-out-link 2>&1 || true)
+    hash=$(printf '%s\n' "$log" | sed -nE 's/^ *got: *(sha256-.*)$/\1/p' | head -1)
+    if [ -z "$hash" ]; then
+        echo "error: could not extract the cargoHash of $attr" >&2
+        exit 1
+    fi
+    sed -i -E "s|$pattern\".*\";|\1\"$hash\";|" "$file"
+}
+
+current=$(sed -nE 's/^  version = "([^"]+)";$/\1/p' "$app")
 # releases/latest skips pre-releases (rc tags) on purpose.
 tag=${RATSPEAK_TAG:-$(github_api repos/ratspeak/Ratspeak/releases/latest | jq -r .tag_name)}
 new=${tag#v}
@@ -38,37 +72,46 @@ if [ "$new" = "$current" ] && [ -z "${RATSPEAK_TAG:-}" ]; then
     exit 0
 fi
 
-tag_date=$(github_api "repos/ratspeak/Ratspeak/commits/$tag" | jq -r .commit.committer.date)
-echo "updating ratspeak $current -> $new (tagged $tag_date)"
-
-sed -i -E "s|^( *version = )\"[^\"]+\";|\1\"$new\";|" package.nix
+pins=$(dependency_set Ratspeak "$tag")
+core_version=$(jq -r '.components[] | select(.id == "ratspeak-core") | .version' <<<"$pins")
+core_commit=$(jq -r '.components[] | select(.id == "ratspeak-core") | .commit' <<<"$pins")
+core_tag=v$core_version
 
-app_hash=$(prefetch Ratspeak "$tag")
-sed -i "/repo = \"Ratspeak\";/,/hash = / s|hash = \".*\";|hash = \"$app_hash\";|" package.nix
+check_tag ratspeak-core "$core_tag" "$core_commit"
 
-for repo in rsReticulum rsLXMF rsLXST lrgp-rs; do
-    rev=$(github_api "repos/ratspeak/$repo/commits?until=$tag_date&per_page=1" | jq -r '.[0].sha')
-    hash=$(prefetch "$repo" "$rev")
-    echo "  $repo -> $rev"
-    sed -i \
-        -e "/repo = \"$repo\";/,/hash = / s|rev = \".*\";|rev = \"$rev\";|" \
-        -e "/repo = \"$repo\";/,/hash = / s|hash = \".*\";|hash = \"$hash\";|" \
-        package.nix
-done
-
-# Two-pass cargoHash: reset to the fake hash, read the real one from the
-# vendor mismatch error, write it back. The build failure is expected here,
-# so it must not trip set -e/pipefail.
-fake="sha256-$(printf 'A%.0s' {1..43})="
-sed -i -E "s|^( *cargoHash = )\".*\";|\1\"$fake\";|" package.nix
-build_log=$(build 2>&1 || true)
-cargo_hash=$(printf '%s\n' "$build_log" | sed -nE 's/^ *got: *(sha256-.*)$/\1/p' | head -1)
-if [ -z "$cargo_hash" ]; then
-    echo "error: could not extract cargoHash from build output" >&2
+# Both packages build against one set of protocol crates.
+siblings=$(sibling_pins <<<"$pins")
+if [ "$siblings" != "$(dependency_set ratspeak-core "$core_tag" | sibling_pins)" ]; then
+    echo "error: ratspeak $new and ratspeak-core $core_version pin different protocol crates" >&2
     exit 1
 fi
-sed -i -E "s|^( *cargoHash = )\".*\";|\1\"$cargo_hash\";|" package.nix
+
+while read -r repo version commit; do
+    check_tag "$repo" "v$version" "$commit"
+done <<<"$siblings"
+
+echo "updating ratspeak $current -> $new, ratspeak-core -> $core_version"
+
+sed -i -E "s|^(  version = )\"[^\"]+\";|\1\"$new\";|" "$app"
+sed -i "/repo = \"Ratspeak\";/,/hash = / s|hash = \".*\";|hash = \"$(prefetch Ratspeak "$tag")\";|" "$app"
+
+sed -i -E "s|^(  version = )\"[^\"]+\";|\1\"$core_version\";|" "$core"
+sed -i "/repo = \"ratspeak-core\";/,/hash = / s|hash = \".*\";|hash = \"$(prefetch ratspeak-core "$core_tag")\";|" "$core"
+
+while read -r repo version _; do
+    echo "  $repo -> v$version"
+    sed -i \
+        -e "/repo = \"$repo\";/,/hash = / s|tag = \".*\";|tag = \"v$version\";|" \
+        -e "/repo = \"$repo\";/,/hash = / s|hash = \".*\";|hash = \"$(prefetch "$repo" "v$version")\";|" \
+        "$core"
+done <<<"$siblings"
+
+# The host and the app are separate Cargo workspaces of ratspeak-core, told
+# apart here by their indentation.
+update_cargo_hash "$core" '^(    cargoHash = )' ratspeak-core.host
+update_cargo_hash "$core" '^(  cargoHash = )' ratspeak-core
+update_cargo_hash "$app" '^(  cargoHash = )' ratspeak
 
 echo "verifying build..."
-build
-echo "ratspeak updated to $new"
+nix-build "$nixpkgs" -A ratspeak --no-out-link
+echo "ratspeak updated to $new, ratspeak-core to $core_version"
