From: "Kasifrasi" <ardit.abrashi03@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] readest: select the app frontend and align Tauri plugins with CEF
Date: Sun, 20 Dec 2026 01:29:14 +0000
Message-ID: <604890.patch.57a46d947031@nixpkgs.nixlore.dev>
In-Reply-To: <604890@nixpkgs.nixlore.dev>
References: <604890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604890/commits/57a46d9470313f1afd71bb4cf7a0ff5e9f1ef995
X-GitHub-Login: Kasifrasi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/re/readest/cef-plugins.patch | 70 +++++++++++++++++++++++
 pkgs/by-name/re/readest/package.nix       |  9 ++-
 2 files changed, 78 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/re/readest/cef-plugins.patch

diff --git a/pkgs/by-name/re/readest/cef-plugins.patch b/pkgs/by-name/re/readest/cef-plugins.patch
new file mode 100644
index 000000000000..ec6c4d224eee
--- /dev/null
+++ b/pkgs/by-name/re/readest/cef-plugins.patch
@@ -0,0 +1,70 @@
+--- a/apps/readest-app/package.json
++++ b/apps/readest-app/package.json
+@@ -148,4 +148,4 @@
+     "@tauri-apps/plugin-haptics": "^2.3.3",
+-    "@tauri-apps/plugin-http": "^2.6.0",
+-    "@tauri-apps/plugin-log": "^2.9.1",
++    "@tauri-apps/plugin-http": "2.5.9",
++    "@tauri-apps/plugin-log": "2.8.0",
+     "@tauri-apps/plugin-opener": "^2.5.5",
+@@ -154,3 +154,3 @@
+     "@tauri-apps/plugin-shell": "~2.3.6",
+-    "@tauri-apps/plugin-updater": "^2.11.0",
++    "@tauri-apps/plugin-updater": "2.10.1",
+     "@tauri-apps/plugin-websocket": "~2.4.3",
+--- a/pnpm-lock.yaml
++++ b/pnpm-lock.yaml
+@@ -243,7 +243,7 @@
+       '@tauri-apps/plugin-http':
+-        specifier: ^2.6.0
+-        version: 2.6.0
++        specifier: 2.5.9
++        version: 2.5.9
+       '@tauri-apps/plugin-log':
+-        specifier: ^2.9.1
+-        version: 2.9.1
++        specifier: 2.8.0
++        version: 2.8.0
+       '@tauri-apps/plugin-opener':
+@@ -261,4 +261,4 @@
+       '@tauri-apps/plugin-updater':
+-        specifier: ^2.11.0
+-        version: 2.11.0
++        specifier: 2.10.1
++        version: 2.10.1
+       '@tauri-apps/plugin-websocket':
+@@ -3539,7 +3539,7 @@
+
+-  '@tauri-apps/plugin-http@2.6.0':
+-    resolution: {integrity: sha512-QYXwbGb4hQ9/8Riv/ejU/kPFFnbBIrBcWwV1LIXv2xBKfoj8lkWfGkd9pkCSsBI/pljPtz+IPqfrE3t3bVl3mg==}
+-
+-  '@tauri-apps/plugin-log@2.9.1':
+-    resolution: {integrity: sha512-8dYNEQOgZcIEqeFtHAsOIGLoptm+j94270Jf2MrGS/zbsYNd4C8DKyOdeYggAyE3ugwr12mTefIfC8lVVEhdlg==}
++  '@tauri-apps/plugin-http@2.5.9':
++    resolution: {integrity: sha512-lCiY0+vs4HvIUSvZrBs8TC3TiCB0MOPRmiUjTq4prW7SlcJE2jdLeT6KBsJrT9Tlplufl7W1pY6SFAO3gCWxDA==}
++
++  '@tauri-apps/plugin-log@2.8.0':
++    resolution: {integrity: sha512-a+7rOq3MJwpTOLLKbL8d0qGZ85hgHw5pNOWusA9o3cf7cEgtYHiGY/+O8fj8MvywQIGqFv0da2bYQDlrqLE7rw==}
+
+@@ -3557,4 +3557,4 @@
+
+-  '@tauri-apps/plugin-updater@2.11.0':
+-    resolution: {integrity: sha512-AE36XkOoSna24G40jZMY15nzAnkXEPL/73tGoseGrtGOHuI/cZwWzHpZFLjKXDPgzYZ435z1gHu28LgrsBwIxQ==}
++  '@tauri-apps/plugin-updater@2.10.1':
++    resolution: {integrity: sha512-NFYMg+tWOZPJdzE/PpFj2qfqwAWwNS3kXrb1tm1gnBJ9mYzZ4WDRrwy8udzWoAnfGCHLuePNLY1WVCNHnh3eRA==}
+
+@@ -11955,3 +11955,3 @@
+
+-  '@tauri-apps/plugin-http@2.6.0':
++  '@tauri-apps/plugin-http@2.5.9':
+     dependencies:
+@@ -11959,3 +11959,3 @@
+
+-  '@tauri-apps/plugin-log@2.9.1':
++  '@tauri-apps/plugin-log@2.8.0':
+     dependencies:
+@@ -11979,3 +11979,3 @@
+
+-  '@tauri-apps/plugin-updater@2.11.0':
++  '@tauri-apps/plugin-updater@2.10.1':
+     dependencies:
diff --git a/pkgs/by-name/re/readest/package.nix b/pkgs/by-name/re/readest/package.nix
index dc0cd103a3d7..5f153bb3cb2f 100644
--- a/pkgs/by-name/re/readest/package.nix
+++ b/pkgs/by-name/re/readest/package.nix
@@ -61,8 +61,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_11;
+    # Match the Rust plugins pinned by Cargo.cef.lock.
+    patches = [ ./cef-plugins.patch ];
     fetcherVersion = 5;
-    hash = "sha256-IKEhkEWNI1jclessSFKxUNmDnGtiLRhntVX9tEzeC2Y=";
+    hash = "sha256-ARXpNjxR9156Cmxg+Gq9IwfurRp2AqAPtIiDYFTMk0o=";
   };
 
   cargoRoot = "../..";
@@ -78,6 +80,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   dontTauriFixup = true;
 
   postPatch = ''
+    patch -d ../.. -p1 < ${./cef-plugins.patch}
+
     # Use nixpkgs' CEF distribution instead of the crate's download cache.
     # The archive metadata check otherwise triggers a separate download.
     substituteInPlace $cargoDepsCopy/source-registry-*/cef-dll-sys-*/build.rs \
@@ -134,6 +138,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   env.CEF_PATH = finalAttrs.passthru.cefPath;
 
   preBuild = ''
+    # The Tauri hook enters src-tauri, where discovery finds the Turso plugin.
+    export TAURI_FRONTEND_PATH="$PWD"
+
     # Assert that `cef-dll-sys` and `cef-binary`'s major versions are the same
     cefMajor=$(
       grep -A1 '^name = "cef-dll-sys"$' "$cargoDepsLockfile" |
