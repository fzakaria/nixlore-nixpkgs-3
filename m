From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] con-leche: init at 0-unstable-2026-12-15
Date: Sun, 22 Nov 2026 17:56:08 +0000
Message-ID: <591796.patch.9e3d5b06b5f6@nixpkgs.nixlore.dev>
In-Reply-To: <591796@nixpkgs.nixlore.dev>
References: <591796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591796/commits/9e3d5b06b5f62f7785abde936bb5eedf8cf3da59
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/con-leche/package.nix | 32 +++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/co/con-leche/package.nix

diff --git a/pkgs/by-name/co/con-leche/package.nix b/pkgs/by-name/co/con-leche/package.nix
new file mode 100644
index 000000000000..b4ae60a79d25
--- /dev/null
+++ b/pkgs/by-name/co/con-leche/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  leanPackages,
+  fetchFromGitHub,
+}:
+
+leanPackages.buildLakePackage {
+  pname = "con-leche";
+  version = "0-unstable-2026-12-15";
+
+  isLibrary = false;
+
+  src = fetchFromGitHub {
+    owner = "leanprover";
+    repo = "con-leche";
+    # Make sure https://github.com/leanprover/con-leche/blob/${rev}/lean-toolchain matches our `lean4`
+    rev = "61dd3abd7ed891256ca75f5033a3653f2f3d0179";
+    hash = "sha256-R+YL3cuT7pILV5ugQs+Uh2ssU8iaPYkCcemy3uKr6gM=";
+  };
+
+  buildTargets = [ "con-leche" ];
+
+  meta = {
+    description = "External lean checker with a proof of consistency";
+    license = lib.licenses.asl20;
+    homepage = "https://github.com/leanprover/con-leche";
+    maintainers = with lib.maintainers; [
+      alejo7797
+      stephen-huan
+    ];
+  };
+}
