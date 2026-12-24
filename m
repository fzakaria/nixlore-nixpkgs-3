From: "elysia" <3302843873@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] autobright-ctl: init at 0-unstable-2026-12-24
Date: Thu, 24 Dec 2026 14:44:11 +0000
Message-ID: <606940.patch.f9316ec14657@nixpkgs.nixlore.dev>
In-Reply-To: <606940@nixpkgs.nixlore.dev>
References: <606940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606940/commits/f9316ec146572ce9af0008e7bb548504a1947c1e
X-GitHub-Login: NikoPit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224144411.EZEi8VcQaiKvnvrvNN3O8LXyR-dqOc5XnIz68lYRTN0@z>

Assisted-by: Codex (GPT-6.3-astra)
---
 pkgs/by-name/au/autobright-ctl/package.nix | 38 ++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/au/autobright-ctl/package.nix

diff --git a/pkgs/by-name/au/autobright-ctl/package.nix b/pkgs/by-name/au/autobright-ctl/package.nix
new file mode 100644
index 000000000000..c0b9bffce3aa
--- /dev/null
+++ b/pkgs/by-name/au/autobright-ctl/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation {
+  pname = "autobright-ctl";
+  version = "0-unstable-2026-12-24";
+
+  src = fetchFromGitHub {
+    owner = "NikoPit";
+    repo = "autobright-ctl";
+    rev = "ecc7853a125b08033642cbbbfd4d45c8146f4cf2";
+    hash = "sha256-7gnHwiSD9NQhOU624L5qzL2ko20QOtPHrnCWpIQ7zEo=";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+    $CC -fobjc-arc -o autobright-ctl autobright-ctl.m -framework Foundation
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 autobright-ctl "$out/bin/autobright-ctl"
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "CLI tool to toggle macOS auto-brightness";
+    homepage = "https://github.com/NikoPit/autobright-ctl";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.NikoPit ];
+    platforms = lib.platforms.darwin;
+    mainProgram = "autobright-ctl";
+  };
+}
