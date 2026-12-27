From: "Victor Sannier" <victor.sannier@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] htp: init at 1.19
Date: Sun, 27 Dec 2026 14:52:45 +0000
Message-ID: <608082.patch.dd21faf9b2c3@nixpkgs.nixlore.dev>
In-Reply-To: <608082@nixpkgs.nixlore.dev>
References: <608082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608082/commits/dd21faf9b2c3e3a1bf8776ed3a46433c2766df68
X-GitHub-Login: vsannier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/htp/package.nix | 40 +++++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/ht/htp/package.nix

diff --git a/pkgs/by-name/ht/htp/package.nix b/pkgs/by-name/ht/htp/package.nix
new file mode 100644
index 000000000000..38094399bb59
--- /dev/null
+++ b/pkgs/by-name/ht/htp/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  versionCheckHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "htp";
+  version = "1.19";
+
+  src = fetchzip {
+    url = "https://downloads.sourceforge.net/project/htp/htp/${finalAttrs.version}/htp-${finalAttrs.version}.tar.gz";
+    hash = "sha256-LVGwfLfkd2rj3cLOZA46TsJmiGWspOs8N5gITyS6pSM=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  enableParallelBuilding = true;
+  buildFlags = [ "src/htp" ];
+
+  doCheck = true;
+
+  installTargets = [ "install-bin" ];
+  installFlags = [ "prefix=${placeholder "out"}" ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--help";
+
+  meta = {
+    description = "HTML pre-processor";
+    homepage = "https://htp.sourceforge.net/";
+    license = lib.licenses.clArtistic;
+    mainProgram = "htp";
+    platforms = lib.platforms.unix;
+    maintainers = [ lib.maintainers.vsannier ];
+  };
+})
