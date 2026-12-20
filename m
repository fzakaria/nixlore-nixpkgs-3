From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cuenv: init at 0.94.0
Date: Sun, 20 Dec 2026 08:56:55 +0000
Message-ID: <604988.patch.564d29402007@nixpkgs.nixlore.dev>
In-Reply-To: <604988@nixpkgs.nixlore.dev>
References: <604988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604988/commits/564d2940200790804972ce5f946067793893492c
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cuenv/package.nix | 50 +++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/cu/cuenv/package.nix

diff --git a/pkgs/by-name/cu/cuenv/package.nix b/pkgs/by-name/cu/cuenv/package.nix
new file mode 100644
index 000000000000..09e3dfd34151
--- /dev/null
+++ b/pkgs/by-name/cu/cuenv/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  rustPackages_1_100,
+  fetchFromGitHub,
+  pkg-config,
+  sqlite,
+  xz,
+  zstd,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPackages_1_100.rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "cuenv";
+  version = "0.94.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "cuenv";
+    repo = "cuenv";
+    tag = finalAttrs.version;
+    hash = "sha256-NHiK/3W1H9u5YseyRyzawVILPoHoTd7d+xx7H2hn6+U=";
+  };
+
+  cargoHash = "sha256-QOQW6Y5W7fA+g+TfJTMycNCkBaoSDXovEPoNGllMr64=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    sqlite
+    xz
+    zstd
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "";
+    homepage = "https://github.com/cuenv/cuenv";
+    changelog = "https://github.com/cuenv/cuenv/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "cuenv";
+  };
+})
