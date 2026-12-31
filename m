From: "Dmitry Alekhine" <dmfr2021y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] grokmirror: init at 2.0.12
Date: Thu, 31 Dec 2026 01:03:10 +0000
Message-ID: <609662.patch.ef4da46d6ff9@nixpkgs.nixlore.dev>
In-Reply-To: <609662@nixpkgs.nixlore.dev>
References: <609662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609662/commits/ef4da46d6ff95ca2c26afea241b61992be6a9ce0
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Dmitry Alekhine <dmfr2021y@gmail.com>
---
 pkgs/by-name/gr/grokmirror/package.nix | 41 ++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/gr/grokmirror/package.nix

diff --git a/pkgs/by-name/gr/grokmirror/package.nix b/pkgs/by-name/gr/grokmirror/package.nix
new file mode 100644
index 000000000000..51ed736688f7
--- /dev/null
+++ b/pkgs/by-name/gr/grokmirror/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  git,
+}:
+
+python3Packages.buildPythonPackage (finalAttrs: {
+  pname = "grokmirror";
+  version = "2.0.12";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "mricon";
+    repo = "grokmirror";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-4UwVcE5IYUmAkgbLTFg5Rw5yZUZWkok3iw7LO8pplV4=";
+  };
+
+  patchPhase = ''
+    runHook prePatch
+    substituteInPlace grokmirror/__init__.py \
+      --replace-fail "GITBIN = '/usr/bin/git'" "GITBIN = '${lib.getExe git}'"
+    runHook postPatch
+  '';
+
+  propagatedBuildInputs = with python3Packages; [
+    packaging
+    requests
+  ];
+
+  meta = {
+    homepage = "https://github.com/mricon/grokmirror";
+    description = "Framework to smartly mirror git repositories";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      dmfrpro
+      maxmosk
+    ];
+  };
+})
