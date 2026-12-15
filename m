From: "zcode" <zcode@goodandready.app>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] voicedeck: build from source
Date: Tue, 15 Dec 2026 13:50:31 +0000
Message-ID: <602780.patch.e4bbfe8b8d7f@nixpkgs.nixlore.dev>
In-Reply-To: <602780@nixpkgs.nixlore.dev>
References: <602780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602780/commits/e4bbfe8b8d7f3698d6964f34a647048c97cbc077
X-GitHub-Login: GooDAnDReaDY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build the Tauri app, frontend and bundled C++ speech engine from the
v0.2.7 source tarball instead of wrapping the upstream AppImage.
Carry the upstream fresh-profile startup fix (a566d81) until 0.2.8.
---
 .../vo/voicedeck/fix-empty-stats.patch        | 213 ++++++++++++++++++
 pkgs/by-name/vo/voicedeck/package.nix         | 111 +++++++--
 2 files changed, 302 insertions(+), 22 deletions(-)
 create mode 100644 pkgs/by-name/vo/voicedeck/fix-empty-stats.patch

diff --git a/pkgs/by-name/vo/voicedeck/fix-empty-stats.patch b/pkgs/by-name/vo/voicedeck/fix-empty-stats.patch
new file mode 100644
index 000000000000..7ee10055670a
--- /dev/null
+++ b/pkgs/by-name/vo/voicedeck/fix-empty-stats.patch
@@ -0,0 +1,213 @@
+diff --git a/src-tauri/src/history.rs b/src-tauri/src/history.rs
+index e416973..01349c1 100644
+--- a/src-tauri/src/history.rs
++++ b/src-tauri/src/history.rs
+@@ -1376,34 +1376,26 @@ pub fn export_history(
+     Ok(entries.len())
+ }
+ 
+-#[tauri::command]
+-pub async fn get_history_stats(app: tauri::AppHandle) -> serde_json::Value {
+-    tauri::async_runtime::spawn_blocking(move || get_history_stats_impl(app))
+-        .await
+-        .unwrap_or_else(|_| serde_json::json!({}))
++fn unix_now() -> u64 {
++    std::time::SystemTime::now()
++        .duration_since(std::time::UNIX_EPOCH)
++        .map(|d| d.as_secs())
++        .unwrap_or(0)
+ }
+ 
+-fn get_history_stats_impl(app: tauri::AppHandle) -> serde_json::Value {
+-    let Ok(path) = index_path(&app) else {
+-        return serde_json::json!({});
+-    };
+-    let Ok(content) = std::fs::read_to_string(path) else {
+-        return serde_json::json!({});
+-    };
+-    let entries: Vec<HistoryEntry> = content
+-        .lines()
+-        .filter_map(|l| serde_json::from_str(l).ok())
+-        .collect();
++/// Builds the full stats payload for the UI. Always returns every field, even
++/// with no history yet: the frontend expects `daily`/`models` to exist.
++fn history_stats_json(
++    entries: &[HistoryEntry],
++    recordings_bytes: u64,
++    now: u64,
++) -> serde_json::Value {
+     let words: u64 = entries
+         .iter()
+         .map(|e| e.text.split_whitespace().count() as u64)
+         .sum();
+     let duration_ms: u64 = entries.iter().map(|e| e.duration_ms).sum();
+     let favorites = entries.iter().filter(|e| e.favorite).count();
+-    let now = std::time::SystemTime::now()
+-        .duration_since(std::time::UNIX_EPOCH)
+-        .map(|d| d.as_secs())
+-        .unwrap_or(0);
+     let mut daily = Vec::new();
+     for back in (0..14).rev() {
+         let day = now.saturating_sub(back * 86_400);
+@@ -1418,19 +1410,9 @@ fn get_history_stats_impl(app: tauri::AppHandle) -> serde_json::Value {
+         daily.push(serde_json::json!({"date": date, "count": count}));
+     }
+     let mut models = std::collections::BTreeMap::new();
+-    for e in &entries {
++    for e in entries {
+         *models.entry(e.model.clone()).or_insert(0u64) += 1;
+     }
+-    let recordings_bytes = crate::history::data_dir(&app)
+-        .ok()
+-        .and_then(|dir| std::fs::read_dir(dir.join("recordings")).ok())
+-        .map(|rd| {
+-            rd.filter_map(|e| e.ok())
+-                .filter_map(|e| e.metadata().ok())
+-                .map(|m| m.len())
+-                .sum::<u64>()
+-        })
+-        .unwrap_or(0);
+     serde_json::json!({
+         "entries": entries.len(),
+         "recordings_bytes": recordings_bytes,
+@@ -1442,6 +1424,37 @@ fn get_history_stats_impl(app: tauri::AppHandle) -> serde_json::Value {
+     })
+ }
+ 
++#[tauri::command]
++pub async fn get_history_stats(app: tauri::AppHandle) -> serde_json::Value {
++    tauri::async_runtime::spawn_blocking(move || get_history_stats_impl(app))
++        .await
++        .unwrap_or_else(|_| history_stats_json(&[], 0, unix_now()))
++}
++
++fn get_history_stats_impl(app: tauri::AppHandle) -> serde_json::Value {
++    let entries: Vec<HistoryEntry> = index_path(&app)
++        .ok()
++        .and_then(|path| std::fs::read_to_string(path).ok())
++        .map(|content| {
++            content
++                .lines()
++                .filter_map(|l| serde_json::from_str(l).ok())
++                .collect()
++        })
++        .unwrap_or_default();
++    let recordings_bytes = data_dir(&app)
++        .ok()
++        .and_then(|dir| std::fs::read_dir(dir.join("recordings")).ok())
++        .map(|rd| {
++            rd.filter_map(|e| e.ok())
++                .filter_map(|e| e.metadata().ok())
++                .map(|m| m.len())
++                .sum::<u64>()
++        })
++        .unwrap_or(0);
++    history_stats_json(&entries, recordings_bytes, unix_now())
++}
++
+ fn epoch_date(secs: u64) -> String {
+     let days = (secs / 86_400) as i64;
+     let z = days + 719_468;
+@@ -1817,3 +1830,62 @@ mod recovery_buffer_tests {
+         assert_eq!(recovered.expires_at, now - 30 + RECOVERY_TTL_SECS);
+     }
+ }
++
++#[cfg(test)]
++mod history_stats_tests {
++    use super::{history_stats_json, HistoryEntry};
++
++    fn entry(created: u64, text: &str, model: &str, favorite: bool) -> HistoryEntry {
++        serde_json::from_value(serde_json::json!({
++            "id": format!("id-{created}-{model}"),
++            "created_at": created.to_string(),
++            "duration_ms": 1_000,
++            "source": "mic",
++            "model": model,
++            "text": text,
++            "audio_file": "a.wav",
++            "favorite": favorite,
++        }))
++        .unwrap()
++    }
++
++    #[test]
++    fn empty_history_returns_full_stats_shape() {
++        let now = 1_700_000_000u64;
++        let stats = history_stats_json(&[], 0, now);
++        assert_eq!(stats["entries"], 0);
++        assert_eq!(stats["words"], 0);
++        assert_eq!(stats["duration_secs"], 0);
++        assert_eq!(stats["favorites"], 0);
++        assert_eq!(stats["recordings_bytes"], 0);
++        assert!(stats["models"].as_object().unwrap().is_empty());
++        let daily = stats["daily"].as_array().unwrap();
++        assert_eq!(daily.len(), 14);
++        assert!(daily.iter().all(|d| d["count"] == 0));
++        assert_eq!(daily[13]["date"], super::epoch_date(now));
++    }
++
++    #[test]
++    fn stats_group_entries_by_day_and_model() {
++        let now = 1_700_000_000u64;
++        let stats = history_stats_json(
++            &[
++                entry(now, "hello world", "m1", true),
++                entry(now - 86_400, "one", "m2", false),
++            ],
++            1_234,
++            now,
++        );
++        assert_eq!(stats["entries"], 2);
++        assert_eq!(stats["words"], 3);
++        assert_eq!(stats["duration_secs"], 2);
++        assert_eq!(stats["favorites"], 1);
++        assert_eq!(stats["recordings_bytes"], 1_234);
++        assert_eq!(stats["models"]["m1"], 1);
++        assert_eq!(stats["models"]["m2"], 1);
++        let daily = stats["daily"].as_array().unwrap();
++        assert_eq!(daily[13]["count"], 1);
++        assert_eq!(daily[12]["count"], 1);
++        assert_eq!(daily[11]["count"], 0);
++    }
++}
+diff --git a/src/components/StudioTabsConfig.tsx b/src/components/StudioTabsConfig.tsx
+index 43a6b61..af47b3b 100644
+--- a/src/components/StudioTabsConfig.tsx
++++ b/src/components/StudioTabsConfig.tsx
+@@ -1656,9 +1656,9 @@ export function SystemTab({ deck, checkTick }: { deck: DeckState; checkTick: num
+             </div>
+           ))}
+         </div>
+-        {stats && Object.keys(stats.models).length > 0 && (
++        {stats && Object.keys(stats.models ?? {}).length > 0 && (
+           <div className="flex flex-wrap gap-2">
+-            {Object.entries(stats.models).map(([name, count]) => (
++            {Object.entries(stats.models ?? {}).map(([name, count]) => (
+               <span key={name} className="text-[11px] px-2 py-0.5 rounded-full" style={{ background: "var(--vd-pill-bg)" }}>
+                 {name}: {count}
+               </span>
+@@ -1667,8 +1667,8 @@ export function SystemTab({ deck, checkTick }: { deck: DeckState; checkTick: num
+         )}
+         {stats && (
+           <div className="flex items-end gap-[3px] h-8">
+-            {stats.daily.map((d) => {
+-              const max = Math.max(1, ...stats.daily.map((x) => x.count));
++            {(stats.daily ?? []).map((d) => {
++              const max = Math.max(1, ...(stats.daily ?? []).map((x) => x.count));
+               return (
+                 <span
+                   key={d.date}
+diff --git a/src/components/StudioTabsPrimary.tsx b/src/components/StudioTabsPrimary.tsx
+index 04920bd..0f4a228 100644
+--- a/src/components/StudioTabsPrimary.tsx
++++ b/src/components/StudioTabsPrimary.tsx
+@@ -84,7 +84,7 @@ export function OverviewTab({
+     .sort((a, b) => Number(activeJob(b.status)) - Number(activeJob(a.status)) || b.id - a.id)
+     .slice(0, 5);
+   const todayKey = new Date().toISOString().slice(0, 10);
+-  const todayCount = stats?.daily.find((d) => d.date === todayKey)?.count ?? 0;
++  const todayCount = (stats?.daily ?? []).find((d) => d.date === todayKey)?.count ?? 0;
+   useEffect(() => {
+     // Opening Overview refreshes availability; the shared deck state updates
+     // the Studio badge and the Flyout banner.
diff --git a/pkgs/by-name/vo/voicedeck/package.nix b/pkgs/by-name/vo/voicedeck/package.nix
index 3fa60b686f3e..a1430bd06989 100644
--- a/pkgs/by-name/vo/voicedeck/package.nix
+++ b/pkgs/by-name/vo/voicedeck/package.nix
@@ -1,32 +1,99 @@
-{ lib, appimageTools, fetchurl }:
+{
+  lib,
+  stdenv,
+  alsa-lib,
+  cargo-tauri,
+  cmake,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  glib-networking,
+  libayatana-appindicator,
+  ninja,
+  nix-update-script,
+  nodejs,
+  npmHooks,
+  openssl,
+  pkg-config,
+  rustPlatform,
+  webkitgtk_4_1,
+  wrapGAppsHook4,
+}:
 
-let
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "voicedeck";
-  version = "0.2.6";
-  src = fetchurl {
-    url = "https://github.com/GooDAnDReaDY/VoiceDeck/releases/download/v${version}/VoiceDeck_${version}_amd64.AppImage";
-    hash = "sha256-wl75d0c05rUKCJsPCJpS3cx9zngPvNMYxreNB2XnG+k=";
+  version = "0.2.7";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "GooDAnDReaDY";
+    repo = "VoiceDeck";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-wlx8Ujkr1VJQKbFG6Xl/SPBSiCW1iRHUA4lffZXc/To=";
   };
-  appimageContents = appimageTools.extractType2 {
-    inherit pname version src;
+
+  # Upstream startup fix (a566d81, first release 0.2.8): a fresh profile has
+  # no history.jsonl and get_history_stats returned {}, leaving Studio blank.
+  patches = [ ./fix-empty-stats.patch ];
+
+  cargoRoot = "src-tauri";
+  buildAndTestSubdir = finalAttrs.cargoRoot;
+  cargoHash = "sha256-sFXpt6UTodnGDr2iuATpyFaNxctXE6Q1jIy+9pp8Rg4=";
+
+  npmDeps = fetchNpmDeps {
+    name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
+    inherit (finalAttrs) src;
+    hash = "sha256-ZuYKrHL5PPZyHadEfSBDc+jnzk23p+72QP+jdhuR54s=";
   };
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
-
-  extraInstallCommands = ''
-    install -m 444 -D ${appimageContents}/VoiceDeck.desktop $out/share/applications/voicedeck.desktop
-    install -m 444 -D ${appimageContents}/voicedeck.png $out/share/icons/hicolor/512x512/apps/voicedeck.png
-    substituteInPlace $out/share/applications/voicedeck.desktop       --replace-fail 'Exec=voicedeck' "Exec=$out/bin/voicedeck"
+
+  nativeBuildInputs = [
+    cargo-tauri.hook
+    cmake
+    ninja
+    nodejs
+    npmHooks.npmConfigHook
+    pkg-config
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ wrapGAppsHook4 ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    alsa-lib
+    glib-networking
+    libayatana-appindicator
+    openssl
+    webkitgtk_4_1
+  ];
+
+  # libappindicator-sys dlopens the library by its bare soname, which is not
+  # in the Nix profile; point it at the store path.
+  postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
+    substituteInPlace $cargoDepsCopy/*/libappindicator-sys-*/src/lib.rs \
+      --replace-fail "libayatana-appindicator3.so.1" "${libayatana-appindicator}/lib/libayatana-appindicator3.so.1"
   '';
 
-  meta = with lib; {
+  buildFeatures = [ "custom-protocol" ];
+
+  # Keep the bundled C/C++ speech engine portable across builders and CPUs.
+  env = {
+    CMAKE_ARGS = lib.concatStringsSep " " [
+      "-DGGML_NATIVE=OFF"
+      "-DGGML_AVX2=OFF"
+      "-DGGML_FMA=OFF"
+      "-DGGML_BMI2=OFF"
+      "-DGGML_AVX512=OFF"
+    ];
+    CMAKE_GENERATOR = "Ninja";
+  };
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
     description = "Local-first voice-to-text for Windows and Linux";
     homepage = "https://voicedeck.dev";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ GooDAnDReaDY ];
-    platforms = [ "x86_64-linux" ];
+    changelog = "https://github.com/GooDAnDReaDY/VoiceDeck/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ lib.maintainers.GooDAnDReaDY ];
+    platforms = lib.platforms.linux;
     mainProgram = "voicedeck";
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
   };
-}
+})
