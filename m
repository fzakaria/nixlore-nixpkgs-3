From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/18] con-leche: init at 0-unstable-2026-11-30
Date: Sun, 22 Nov 2026 17:56:21 +0000
Message-ID: <591796.patch.aa2482822310@nixpkgs.nixlore.dev>
In-Reply-To: <591796@nixpkgs.nixlore.dev>
References: <591796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591796/commits/aa2482822310fc81868f4d3deac02605de8b1ac1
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
index 000000000000..721650fc19ff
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
+  version = "0-unstable-2026-11-30";
+
+  isLibrary = false;
+
+  src = fetchFromGitHub {
+    owner = "leanprover";
+    repo = "con-leche";
+    # Make sure https://github.com/leanprover/con-leche/blob/${rev}/lean-toolchain matches our `lean4`
+    rev = "b39985264357084714510fb740b6bb1bd41d1e67";
+    hash = "sha256-gCXtBNrP+LjyOsCocu+sGzh3oyrw+vbU/GAZBhtNwAE=";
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
