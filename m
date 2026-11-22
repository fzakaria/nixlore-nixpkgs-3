From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/16] con-leche: init at 0-unstable-2026-11-17
Date: Sun, 22 Nov 2026 17:56:19 +0000
Message-ID: <591796.patch.7d1e83e5cf39@nixpkgs.nixlore.dev>
In-Reply-To: <591796@nixpkgs.nixlore.dev>
References: <591796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591796/commits/7d1e83e5cf39bf4077081f725074d36ad63e4caf
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/con-leche/package.nix | 30 +++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/co/con-leche/package.nix

diff --git a/pkgs/by-name/co/con-leche/package.nix b/pkgs/by-name/co/con-leche/package.nix
new file mode 100644
index 000000000000..fc350e8916e7
--- /dev/null
+++ b/pkgs/by-name/co/con-leche/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  leanPackages,
+  fetchFromGitHub,
+}:
+
+leanPackages.buildLakePackage {
+  pname = "con-leche";
+  version = "0-unstable-2026-11-17";
+
+  isLibrary = false;
+
+  src = fetchFromGitHub {
+    owner = "leanprover";
+    repo = "con-leche";
+    # Make sure https://github.com/leanprover/con-leche/blob/${rev}/lean-toolchain matches our `lean4`
+    rev = "cd2eceab2e9b10404c663b468639c8aa99d0d1f2";
+    hash = "sha256-UyimwRmQCLG/SPnFdezKL8hdQ1SVIy0m4u9LCIp0rHY=";
+  };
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
