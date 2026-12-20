From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sys4lang: init at 0.10.0
Date: Sun, 20 Dec 2026 10:20:02 +0000
Message-ID: <605018.patch.f98c34f6af49@nixpkgs.nixlore.dev>
In-Reply-To: <605018@nixpkgs.nixlore.dev>
References: <605018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605018/commits/f98c34f6af490e1d4750a0bb93d10bb2a07c2a6d
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/sy/sys4lang/package.nix | 67 ++++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/sy/sys4lang/package.nix

diff --git a/pkgs/by-name/sy/sys4lang/package.nix b/pkgs/by-name/sy/sys4lang/package.nix
new file mode 100644
index 000000000000..a073f51e550f
--- /dev/null
+++ b/pkgs/by-name/sy/sys4lang/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  ocamlPackages,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+ocamlPackages.buildDunePackage (finalAttrs: {
+  pname = "sys4lang";
+  version = "0.10.0";
+
+  __structuredAttrs = true;
+
+  minimalOCamlVersion = "5.2";
+
+  src = fetchFromGitHub {
+    owner = "kichikuou";
+    repo = "sys4lang";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-I/O1yTzmsUMVpQlzJ05OLDvADp8T01tovDQ3F5z27F8=";
+  };
+
+  nativeBuildInputs = [ ocamlPackages.menhir ];
+
+  buildInputs = with ocamlPackages; [
+    base
+    camlzip
+    cmdliner
+    dune-build-info
+    eio_main
+    fpath
+    linol
+    linol-eio
+    ppx_deriving
+    ppx_yojson_conv_lib
+    stdio
+    yojson
+  ];
+
+  checkInputs = [ ocamlPackages.ppx_expect ];
+  doCheck = true;
+
+  # The default checkPhase passes -p, which skips tests outside the sys4lang package
+  # and selects the release profile, where the inline tests are dropped
+  checkPhase = ''
+    runHook preCheck
+
+    dune runtest ''${enableParallelBuilding:+-j $NIX_BUILD_CORES}
+
+    runHook postCheck
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Compiler, decompiler and language server for AliceSoft's System 4 game engine";
+    homepage = "https://github.com/kichikuou/sys4lang";
+    changelog = "https://github.com/kichikuou/sys4lang/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ iedame ];
+    mainProgram = "sys4c";
+  };
+})
