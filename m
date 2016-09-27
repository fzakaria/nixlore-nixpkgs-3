From: "Langston Barrett" <langston.barrett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] idrisPackages.lens: init at 2016-10-05
Date: Tue, 27 Sep 2016 21:33:22 +0000
Message-ID: <19018.patch.5faae6f3fab7@nixpkgs.nixlore.dev>
In-Reply-To: <19018@nixpkgs.nixlore.dev>
References: <19018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19018/commits/5faae6f3fab7d45d753e2a2bc764447469d8bba4
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/idris-modules/lens.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)
 create mode 100644 pkgs/development/idris-modules/lens.nix

diff --git a/pkgs/development/idris-modules/lens.nix b/pkgs/development/idris-modules/lens.nix
new file mode 100644
index 000000000000..9f87accdc938
--- /dev/null
+++ b/pkgs/development/idris-modules/lens.nix
@@ -0,0 +1,21 @@
+{ build-idris-package, fetchFromGitHub, lib, idris, base, prelude, bifunctors  }:
+
+build-idris-package {
+  name = "lens-2016-10-05";
+
+  src = fetchFromGitHub {
+    owner = "HuwCampbell";
+    repo = "idris-lens";
+    rev = "6664ef62396a956ee728b3a785acf77a60c3b670";
+    sha256 = "1bcczp46p5kkqp5k07p49y08ch6m5rzkdlx5m9wpvmzwxr50wln8";
+  };
+
+  propagatedBuildInputs = [ prelude base bifunctors ];
+
+  meta = {
+    description = "Small port of Control.Lens to Idris";
+    homepage = https://github.com/HuwCampbell/idris-lens;
+    license = lib.licenses.bsd3;
+    inherit (idris.meta) platforms;
+  };
+}
