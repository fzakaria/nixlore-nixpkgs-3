From: "alfarel" <alfarelcynthesis@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.janome: init at 0.5.2
Date: Thu, 10 Dec 2026 17:48:12 +0000
Message-ID: <600440.patch.f66356479521@nixpkgs.nixlore.dev>
In-Reply-To: <600440@nixpkgs.nixlore.dev>
References: <600440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600440/commits/f66356479521cc97856afadd0bec6ecada684d26
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/janome/default.nix         | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/janome/default.nix

diff --git a/pkgs/development/python-modules/janome/default.nix b/pkgs/development/python-modules/janome/default.nix
new file mode 100644
index 000000000000..40bc6262f618
--- /dev/null
+++ b/pkgs/development/python-modules/janome/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  psutil,
+  pytestCheckHook,
+  nix-update-script,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "janome";
+  version = "0.5.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mocobeta";
+    repo = "janome";
+    tag = finalAttrs.version;
+    hash = "sha256-2BOeTgbLnUh7IdXv+3JRFsyUnM3TZAhjwDDI0U12vS0=";
+  };
+
+  build-system = [ hatchling ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    psutil
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Japanese morphological analysis engine written in pure Python";
+    homepage = "https://github.com/mocobeta/janome";
+    changelog = "https://github.com/mocobeta/janome/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ alfarel ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0fcfa0011049..a6a4bd9b2864 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8896,6 +8896,8 @@ self: super: with self; {
 
   jamo = callPackage ../development/python-modules/jamo { };
 
+  janome = callPackage ../development/python-modules/janome { };
+
   janus = callPackage ../development/python-modules/janus { };
 
   jaraco-abode = callPackage ../development/python-modules/jaraco-abode { };
