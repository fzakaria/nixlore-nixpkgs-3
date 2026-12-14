From: "Dmitry Alekhine" <dmfr2021y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] qcomtee: init at 1.0.2
Date: Mon, 14 Dec 2026 19:56:39 +0000
Message-ID: <602453.patch.b0fd5fbe517f@nixpkgs.nixlore.dev>
In-Reply-To: <602453@nixpkgs.nixlore.dev>
References: <602453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602453/commits/b0fd5fbe517f44a65d5dc4a12103d38f0cae4cc8
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Dmitry Alekhine <dmfr2021y@gmail.com>
---
 pkgs/by-name/qc/qcomtee/package.nix | 48 +++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/qc/qcomtee/package.nix

diff --git a/pkgs/by-name/qc/qcomtee/package.nix b/pkgs/by-name/qc/qcomtee/package.nix
new file mode 100644
index 000000000000..85092b0311c6
--- /dev/null
+++ b/pkgs/by-name/qc/qcomtee/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  qcbor,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "qcomtee";
+  version = "1.0.2";
+
+  src = fetchFromGitHub {
+    owner = "qualcomm";
+    repo = "quic-teec";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-i3rj0DmFPlch5E/9P5wxQ9aiBYtFxaKVjo0tR4UoV7o=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ qcbor ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_UNITTEST" true)
+    (lib.cmakeFeature "QCBOR_DIR_HINT" "${qcbor}")
+  ];
+
+  postInstall = ''
+    install -Dm755 tests/qcomteetest "$out/bin/qcomteetest"
+  '';
+
+  strictDeps = true;
+  __structuredAttrs = true;
+  enableParallelBuilding = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Qualcomm QTEE client library and diagnostics";
+    homepage = "https://github.com/qualcomm/quic-teec";
+    changelog = "https://github.com/qualcomm/quic-teec/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ dmfrpro ];
+    platforms = lib.platforms.linux;
+    mainProgram = "qcomteetest";
+  };
+})
