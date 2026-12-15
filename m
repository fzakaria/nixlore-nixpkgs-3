From: "repparw" <ubritos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aw-sync: init at 0.14.2
Date: Tue, 15 Dec 2026 15:25:15 +0000
Message-ID: <602812.patch.491c66633062@nixpkgs.nixlore.dev>
In-Reply-To: <602812@nixpkgs.nixlore.dev>
References: <602812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602812/commits/491c6663306241a6659fb167944fbf05d69d7ec5
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex GPT-6.3-astra
---
 .../office/activitywatch/default.nix          | 61 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 62 insertions(+)

diff --git a/pkgs/applications/office/activitywatch/default.nix b/pkgs/applications/office/activitywatch/default.nix
index 4335838e8981..ab8177efde6b 100644
--- a/pkgs/applications/office/activitywatch/default.nix
+++ b/pkgs/applications/office/activitywatch/default.nix
@@ -1,6 +1,9 @@
 {
   lib,
   fetchFromGitHub,
+  fetchpatch,
+  nix-update-script,
+  versionCheckHook,
   rustPlatform,
   makeWrapper,
   pkg-config,
@@ -232,6 +235,64 @@ rec {
     };
   };
 
+  aw-sync = rustPlatform.buildRustPackage {
+    pname = "aw-sync";
+    inherit version;
+    __structuredAttrs = true;
+
+    src = sources;
+    sourceRoot = "source/aw-server-rust";
+    inherit (aw-server-rust) cargoDeps buildInputs preCheck;
+
+    patches = [
+      # Fix panics when parsing comma-separated CLI arguments.
+      (fetchpatch {
+        url = "https://github.com/ActivityWatch/aw-server-rust/commit/b0422a7788fb53395808dec53ed80b0661564ea4.patch";
+        hash = "sha256-OX2PzHiGAodewrvzGs70LG4TsNVmqBJJTiA5B2Xo4EQ=";
+      })
+    ];
+
+    postPatch = ''
+      # Avoid ambiguous workspace features in cargo-auditable.
+      substituteInPlace aw-sync/Cargo.toml \
+        --replace-fail '"clap", "ctrlc"' '"dep:clap", "dep:ctrlc"'
+      substituteInPlace aw-sync/src/main.rs \
+        --replace-fail 'version = "0.1"' 'version = "${version}"'
+    '';
+
+    nativeBuildInputs = [
+      pkg-config
+      perl
+    ];
+
+    buildAndTestSubdir = "aw-sync";
+    cargoBuildFlags = [ "--bin=aw-sync" ];
+
+    nativeInstallCheckInputs = [ versionCheckHook ];
+    doInstallCheck = true;
+
+    passthru = {
+      # These packages share the ActivityWatch release and have their own dependency hashes.
+      inherit aw-notify aw-webui;
+      updateScript = nix-update-script {
+        extraArgs = [
+          "--subpackage=aw-notify"
+          "--subpackage=aw-webui"
+        ];
+      };
+    };
+
+    meta = {
+      description = "Synchronize ActivityWatch data between devices";
+      homepage = "https://github.com/ActivityWatch/aw-server-rust/tree/master/aw-sync";
+      changelog = "https://github.com/ActivityWatch/activitywatch/releases/tag/v${version}";
+      maintainers = [ lib.maintainers.repparw ];
+      mainProgram = "aw-sync";
+      platforms = lib.platforms.linux;
+      license = lib.licenses.mpl20;
+    };
+  };
+
   aw-webui = buildNpmPackage {
     pname = "aw-webui";
     inherit version;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0faf80b2f067..dd60d3529f3e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7536,6 +7536,7 @@ with pkgs;
     aw-qt
     aw-notify
     aw-server-rust
+    aw-sync
     aw-watcher-afk
     aw-watcher-window
     ;
