From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] edga: init at 0.4.2
Date: Thu, 31 Dec 2026 09:48:57 +0000
Message-ID: <609763.patch.fca96d4a77a2@nixpkgs.nixlore.dev>
In-Reply-To: <609763@nixpkgs.nixlore.dev>
References: <609763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609763/commits/fca96d4a77a2eb80af08e0184a69c332948fa965
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/ed/edga/package.nix | 62 ++++++++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/ed/edga/package.nix

diff --git a/pkgs/by-name/ed/edga/package.nix b/pkgs/by-name/ed/edga/package.nix
new file mode 100644
index 000000000000..1c40e2105adc
--- /dev/null
+++ b/pkgs/by-name/ed/edga/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  python3,
+  versionCheckHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "edga";
+  version = "0.4.2";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "AppThreat";
+    repo = "edga";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-eK0+37x04QlqPdcpPN3H812nIolwqCA4FggQS/LR8iA=";
+  };
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'add_link_options("$<$<CONFIG:Release>:-static>" "$<$<CONFIG:Release>:-s>")' ""
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    python3
+  ];
+
+  nativeCheckInputs = [
+    (python3.withPackages (ps: [ ps.jsonschema ]))
+  ];
+
+  doCheck = true;
+
+  checkPhase = ''
+    runHook preCheck
+
+    python3 ../tests/run.py --edga ./bin/edga
+
+    runHook postCheck
+  '';
+
+  # edga_main.cpp uses --edga-version rather than --version
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "--edga-version";
+
+  meta = {
+    description = "EDG C/C++ front end with a JSON back end for AppThreat static analysis";
+    homepage = "https://github.com/AppThreat/edga";
+    changelog = "https://github.com/AppThreat/edga/releases/tag/${finalAttrs.src.tag}";
+    license = with lib.licenses; [ asl20 ];
+    teams = with lib.teams; [ ngi ];
+    mainProgram = "edga";
+  };
+})
