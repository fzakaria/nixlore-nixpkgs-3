From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] jellystat-ui: init at 0-unstable-2026-12-19
Date: Sun, 13 Dec 2026 08:04:36 +0000
Message-ID: <601738.patch.e839e024b71d@nixpkgs.nixlore.dev>
In-Reply-To: <601738@nixpkgs.nixlore.dev>
References: <601738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601738/commits/e839e024b71d9ad0a2d53c44f0a2c9cc2bfe007d
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jellystat-ui/package.nix      | 63 +++++++++++++++++
 .../je/jellystat/remove-hardcoded-path.patch  | 69 -------------------
 2 files changed, 63 insertions(+), 69 deletions(-)
 create mode 100644 pkgs/by-name/je/jellystat-ui/package.nix
 delete mode 100644 pkgs/by-name/je/jellystat/remove-hardcoded-path.patch

diff --git a/pkgs/by-name/je/jellystat-ui/package.nix b/pkgs/by-name/je/jellystat-ui/package.nix
new file mode 100644
index 000000000000..0e31cb30a01e
--- /dev/null
+++ b/pkgs/by-name/je/jellystat-ui/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nodejs_24,
+  nix-update-script,
+  nixosTests,
+}:
+buildNpmPackage (finalAttrs: {
+  pname = "jellystat-ui";
+  # Upstream has no versioned releases, only a build of every commit to main.
+  version = "0-unstable-2026-12-19";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "JellyStat";
+    repo = "Jellystat-UI";
+    rev = "93819d25d4818826d4dd5f22de95ea24a9531f9b";
+    hash = "sha256-/cA/vM7HVSTnza/9KfvLrI8WyUWRI3bZip4re7mde7M=";
+  };
+
+  nodejs = nodejs_24;
+
+  npmDepsFetcherVersion = 2;
+  npmDepsHash = "sha256-jYobTs3mN5knj0Fwikp9AqBhy+4HCHazPAmQJ9vsHV0=";
+
+  makeCacheWritable = true;
+
+  env.NEXT_TELEMETRY_DISABLED = "1";
+
+  installPhase = ''
+    runHook preInstall
+
+    cp -r out $out
+    # The API reports the running UI build from the name of this marker file,
+    # as upstream's release zips do.
+    touch $out/${builtins.substring 0 7 finalAttrs.src.rev}.emtag
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version=branch"
+        "--version-regex=(0-unstable-.*)"
+      ];
+    };
+    # The UI tracks upstream's main branch, so check it still works with the
+    # packaged API.
+    tests = { inherit (nixosTests) jellystat; };
+  };
+
+  meta = {
+    description = "Web interface for Jellystat";
+    homepage = "https://github.com/JellyStat/Jellystat-UI";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ mistyttm ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/by-name/je/jellystat/remove-hardcoded-path.patch b/pkgs/by-name/je/jellystat/remove-hardcoded-path.patch
deleted file mode 100644
index 62aeec9e008c..000000000000
--- a/pkgs/by-name/je/jellystat/remove-hardcoded-path.patch
+++ /dev/null
@@ -1,69 +0,0 @@
-diff --git a/backend/classes/backup.js b/backend/classes/backup.js
---- a/backend/classes/backup.js
-+++ b/backend/classes/backup.js
-@@ -19,1 +19,3 @@
--const backupfolder = "backup-data";
-+const backupfolder = process.env.JS_BACKUP_DIR
-+  ? path.resolve(process.env.JS_BACKUP_DIR)
-+  : path.join(__dirname, "..", "backup-data");
-@@ -84,1 +84,1 @@
--    const backuppath = path.join(__dirname, "..", backupfolder);
-+    const backuppath = backupfolder;
-@@ -111,1 +111,1 @@
--    const directoryPath = path.join(__dirname, "..", backupfolder, `backup_${now.format("YYYY-MM-DD HH-mm-ss")}.jsonl`);
-+    const directoryPath = path.join(backupfolder, `backup_${now.format("YYYY-MM-DD HH-mm-ss")}.jsonl`);
-@@ -157,1 +157,1 @@
--    const directoryPathDelete = path.join(__dirname, "..", backupfolder);
-+    const directoryPathDelete = backupfolder;
-@@ -184,1 +184,1 @@
--      const oldBackupFile = path.join(__dirname, "..", backupfolder, oldBackup.name);
-+      const oldBackupFile = path.join(backupfolder, oldBackup.name);
-diff --git a/backend/classes/env.js b/backend/classes/env.js
---- a/backend/classes/env.js
-+++ b/backend/classes/env.js
-@@ -19,1 +19,6 @@
--  const outputPath = path.join(__dirname, "..", "..", "dist", "env.js");
-+  const envDir = process.env.JS_ENV_DIR ? path.resolve(process.env.JS_ENV_DIR) : path.join(__dirname, "..", "..", "dist");
-+  const outputPath = path.join(envDir, "env.js");
-+
-+  if (process.env.JS_ENV_DIR) {
-+    fs.mkdirSync(envDir, { recursive: true });
-+  }
-diff --git a/backend/routes/backup.js b/backend/routes/backup.js
---- a/backend/routes/backup.js
-+++ b/backend/routes/backup.js
-@@ -31,1 +31,3 @@
--const backupfolder = "backup-data";
-+const backupfolder = process.env.JS_BACKUP_DIR
-+  ? path.resolve(process.env.JS_BACKUP_DIR)
-+  : path.join(__dirname, "..", "backup-data");
-@@ -312,1 +312,1 @@
--    const filePath = path.join(__dirname, "..", backupfolder, filename);
-+    const filePath = path.join(backupfolder, filename);
-@@ -331,1 +331,1 @@
--    const directoryPath = path.join(__dirname, "..", backupfolder);
-+    const directoryPath = backupfolder;
-@@ -358,1 +358,1 @@
--  const filePath = path.join(__dirname, "..", backupfolder, filename);
-+  const filePath = path.join(backupfolder, filename);
-@@ -366,1 +366,1 @@
--    const filePath = path.join(__dirname, "..", backupfolder, filename);
-+    const filePath = path.join(backupfolder, filename);
-@@ -385,1 +385,1 @@
--    cb(null, path.join(__dirname, "..", backupfolder)); // Set the destination folder for uploaded files
-+    cb(null, backupfolder); // Set the destination folder for uploaded files
-diff --git a/backend/server.js b/backend/server.js
---- a/backend/server.js
-+++ b/backend/server.js
-@@ -107,0 +108,11 @@
-+// When JS_ENV_DIR is set, env.js is written outside of `root` (e.g. because
-+// `root` lives on a read-only filesystem), so serve it explicitly from
-+// there instead of relying on the findFile() lookup below, which only
-+// searches under `root`.
-+if (process.env.JS_ENV_DIR) {
-+  const envDir = path.resolve(process.env.JS_ENV_DIR);
-+  app.get(/\/env\.js$/, (req, res) => {
-+    res.sendFile(path.join(envDir, "env.js"));
-+  });
-+}
-+
