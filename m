From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jasmine-gjs: init at 3.10.1-unstable-2025-01-15
Date: Tue, 22 Dec 2026 09:26:27 +0000
Message-ID: <605931.patch.57fb15359676@nixpkgs.nixlore.dev>
In-Reply-To: <605931@nixpkgs.nixlore.dev>
References: <605931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605931/commits/57fb1535967623936c44fd6785c6bff3caf92439
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jasmine-gjs/package.nix | 52 +++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/ja/jasmine-gjs/package.nix

diff --git a/pkgs/by-name/ja/jasmine-gjs/package.nix b/pkgs/by-name/ja/jasmine-gjs/package.nix
new file mode 100644
index 000000000000..366dc7fcdfb6
--- /dev/null
+++ b/pkgs/by-name/ja/jasmine-gjs/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gjs,
+  meson,
+  ninja,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation {
+  pname = "jasmine-gjs";
+  version = "3.10.1-unstable-2025-01-15";
+
+  src = fetchFromGitHub {
+    owner = "ptomato";
+    repo = "jasmine-gjs";
+    rev = "856465dddbd92e82e574891e1ebc79e17d7b708a";
+    hash = "sha256-oXX6gURacmkMZ7h/NkNXhH1UTo7Jq8OyMP7ETtZx/NY=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    gjs
+    meson
+    ninja
+  ];
+
+  # The fixup phase cannot patch the `/usr/bin/env -S gjs` shebangs because no
+  # host input provides `env`.
+  postPatch = ''
+    substituteInPlace bin/jasmine.in bin/jasmine-runner.in \
+      --replace-fail "/usr/bin/env -S gjs" "${lib.getExe gjs}"
+  '';
+
+  doCheck = true;
+
+  # Follows the default branch, which has only had fixes and an update of the
+  # bundled Jasmine since the last release (3.10.1) in July 2024.
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "Jasmine test framework for GJS";
+    homepage = "https://github.com/ptomato/jasmine-gjs";
+    license = lib.licenses.mit;
+    mainProgram = "jasmine";
+    maintainers = with lib.maintainers; [ ilkecan ];
+    inherit (gjs.meta) platforms;
+  };
+}
