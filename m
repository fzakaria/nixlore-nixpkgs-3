From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] pnpm-mirror: init at 0-unstable-2026-11-01
Date: Sun, 14 Jun 2026 13:38:25 +0000
Message-ID: <531657.patch.d8ee01a6988a@nixpkgs.nixlore.dev>
In-Reply-To: <531657@nixpkgs.nixlore.dev>
References: <531657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531657/commits/d8ee01a6988a8f4390f0819a27cbf82cd8d47e37
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/pn/pnpm-mirror/package.nix | 51 +++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/pn/pnpm-mirror/package.nix

diff --git a/pkgs/by-name/pn/pnpm-mirror/package.nix b/pkgs/by-name/pn/pnpm-mirror/package.nix
new file mode 100644
index 000000000000..774afab8a4a0
--- /dev/null
+++ b/pkgs/by-name/pn/pnpm-mirror/package.nix
@@ -0,0 +1,51 @@
+{
+  buildNpmPackage,
+  fetchFromGitHub,
+  lib,
+  nodejs-slim,
+  tests,
+}:
+buildNpmPackage {
+  pname = "pnpm-mirror";
+  version = "0-unstable-2026-11-01";
+
+  src = fetchFromGitHub {
+    owner = "Scrumplex";
+    repo = "pnpm-mirror";
+    rev = "2dff77ebc097d4117db47d81835eb8ed271718ec";
+    hash = "sha256-82N6BCz7sk/+iOIbkOLA1zd1X5UI8yfbkbTkicH7krE=";
+  };
+
+  nodejs = nodejs-slim;
+  nativeBuildInputs = lib.optional (builtins.hasAttr "npm" nodejs-slim) nodejs-slim.npm;
+
+  npmDepsHash = "sha256-GVumes1iqylFHBOvP2MarGgqNYmKzQbECaYe38a7Huw=";
+
+  checkPhase = ''
+    runHook preCheck
+
+    CI=true npm run test
+
+    runHook postCheck
+  '';
+
+  postInstall = ''
+    makeWrapper ${lib.getExe nodejs-slim} $out/bin/pnpm-mirror \
+      --add-flags "$out/lib/node_modules/pnpm-mirror"
+  '';
+
+  passthru.tests = {
+    inherit (tests) pnpm;
+  };
+
+  __structuredAttrs = true;
+  doCheck = true;
+
+  meta = {
+    description = "Tool to generate local mirrors/caches of dependencies referenced in pnpm-lock.yaml files";
+    homepage = "https://github.com/Scrumplex/pnpm-mirror";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "pnpm-mirror";
+    maintainers = with lib.maintainers; [ Scrumplex ];
+  };
+}
