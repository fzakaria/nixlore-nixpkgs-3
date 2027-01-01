From: "MrAbhi19" <214151262+MrAbhi19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] davinci: init at 1.4.0
Date: Fri, 01 Jan 2027 09:03:46 +0000
Message-ID: <610085.patch.6c80459781fb@nixpkgs.nixlore.dev>
In-Reply-To: <610085@nixpkgs.nixlore.dev>
References: <610085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610085/commits/6c80459781fbce74d74a0a93ff0c32ff6757a608
X-GitHub-Login: MrAbhi19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/davinci/package.nix | 54 +++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/da/davinci/package.nix

diff --git a/pkgs/by-name/da/davinci/package.nix b/pkgs/by-name/da/davinci/package.nix
new file mode 100644
index 000000000000..6b2157be326c
--- /dev/null
+++ b/pkgs/by-name/da/davinci/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  zlib,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonPackage (finalAttrs: {
+  pname = "davinci";
+  version = "1.4.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "IHP-GmbH";
+    repo = "davinci";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-bFZL0bKwNcOBvUm44jddC2CCfzlvNNdBgKi1RPbbYSA=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/python";
+
+  # Ensure portable x86-64 binaries instead of -march=native, and
+  # work around missing <climits> include in calibrate.cpp with newer GCC.
+  env = {
+    DAVINCI_MARCH = "generic";
+    NIX_CFLAGS_COMPILE = "-include climits";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+    wheel
+    cython
+  ];
+
+  buildInputs = [
+    zlib
+  ];
+
+  dependencies = with python3Packages; [
+    numpy
+  ];
+
+  pythonImportsCheck = [ "davinci" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Hierarchical DRC engine for large IC layouts";
+    homepage = "https://github.com/IHP-GmbH/davinci";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ MrAbhi19 ];
+  };
+})
