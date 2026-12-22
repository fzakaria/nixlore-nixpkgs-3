From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flake-input-linter: init at 0.3.0-unstable-2026-08-24
Date: Tue, 22 Dec 2026 20:45:36 +0000
Message-ID: <606126.patch.f8b4c3ab11b8@nixpkgs.nixlore.dev>
In-Reply-To: <606126@nixpkgs.nixlore.dev>
References: <606126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606126/commits/f8b4c3ab11b82a8347bc0df09a081ce9fd1f6d95
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/fl/flake-input-linter/package.nix | 55 +++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/fl/flake-input-linter/package.nix

diff --git a/pkgs/by-name/fl/flake-input-linter/package.nix b/pkgs/by-name/fl/flake-input-linter/package.nix
new file mode 100644
index 000000000000..8b4434af7879
--- /dev/null
+++ b/pkgs/by-name/fl/flake-input-linter/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  fetchFromGitHub,
+  libgit2,
+  nix-update-script,
+  openssl,
+  pkg-config,
+  rustPlatform,
+  zlib,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "flake-input-linter";
+  version = "0.3.0-unstable-2026-08-24";
+
+  src = fetchFromGitHub {
+    owner = "NotAShelf";
+    repo = "flint";
+    rev = "f7068f0dd680a03a2e582e41f84edc209953bf6f";
+    hash = "sha256-EWF7m/owKIFCafcx9CHOHFg1cmzNoqGHW4O44Fpgpd8=";
+  };
+
+  cargoHash = "sha256-J542iH7iG2Vr32a6Om1aYu3bXsNFkdjrGuMwRU3H8dI=";
+
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    libgit2
+    openssl
+    zlib
+  ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version"
+      "branch"
+      # nix-update picks the highest tag, but the v2.0.0 tag predates the
+      # actual latest release. Drop this once a release above 2.0.0 exists.
+      "--version-regex"
+      "(?!v2\\.0\\.0)(.*)"
+    ];
+  };
+
+  meta = {
+    description = "Linter that finds duplicate and outdated inputs in flake.lock files";
+    homepage = "https://github.com/NotAShelf/flint";
+    license = lib.licenses.mpl20;
+    mainProgram = "flint";
+    maintainers = with lib.maintainers; [ ilkecan ];
+  };
+}
