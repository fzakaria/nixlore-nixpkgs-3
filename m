From: "Yacine Hmito" <yacine.hmito@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] idris-modules: 4 new modules
Date: Wed, 25 May 2016 19:04:22 +0000
Message-ID: <15706.patch.1722cb8bf4f8@nixpkgs.nixlore.dev>
In-Reply-To: <15706@nixpkgs.nixlore.dev>
References: <15706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15706/commits/1722cb8bf4f820b1c08d93d4ee86e7737ba94dbc
X-GitHub-Login: yacinehmito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- test
- lightyear
- IdrisScript
- containers
---
 pkgs/development/idris-modules/TODO.md        |  4 ++-
 pkgs/development/idris-modules/containers.nix | 28 +++++++++++++++
 .../development/idris-modules/idrisscript.nix | 27 +++++++++++++++
 pkgs/development/idris-modules/lightyear.nix  | 27 +++++++++++++++
 pkgs/development/idris-modules/test.nix       | 34 +++++++++++++++++++
 5 files changed, 119 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/idris-modules/containers.nix
 create mode 100644 pkgs/development/idris-modules/idrisscript.nix
 create mode 100644 pkgs/development/idris-modules/lightyear.nix
 create mode 100644 pkgs/development/idris-modules/test.nix

diff --git a/pkgs/development/idris-modules/TODO.md b/pkgs/development/idris-modules/TODO.md
index 4dcaa61829a8..9713bace626e 100644
--- a/pkgs/development/idris-modules/TODO.md
+++ b/pkgs/development/idris-modules/TODO.md
@@ -1,3 +1,5 @@
 * Build the RTS separately from Idris
 * idris2nix
-* Only require gmp, rts when compiling executables
\ No newline at end of file
+* Only require gmp, rts when compiling executables
+* Versioning
+* Explicit list of packages (to be discussed)
diff --git a/pkgs/development/idris-modules/containers.nix b/pkgs/development/idris-modules/containers.nix
new file mode 100644
index 000000000000..bf210aab6fcc
--- /dev/null
+++ b/pkgs/development/idris-modules/containers.nix
@@ -0,0 +1,28 @@
+{ build-idris-package
+, fetchFromGitHub
+, prelude
+, base
+, effects
+, test
+, lib
+, idris
+}: build-idris-package {
+  name = "containers";
+
+  src = fetchFromGitHub {
+    owner = "jfdm";
+    repo = "idris-containers";
+    rev = "4a7c1c3b84bf9eab956fdc5b5c19728b6b290aeb";
+    sha256 = "09bs9q0hhij455vs14ys8bj6p3ydkx65ymprq7aql6zlh0c86gb8";
+  };
+
+  propagatedBuildInputs = [ prelude base effects test ];
+
+  meta = {
+    description = "Various data structures for use in Idris";
+    homepage = https://github.com/ziman/lightyear;
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ gpyh ];
+    inherit (idris.meta) platforms;
+  };
+}
diff --git a/pkgs/development/idris-modules/idrisscript.nix b/pkgs/development/idris-modules/idrisscript.nix
new file mode 100644
index 000000000000..7b7812ac537c
--- /dev/null
+++ b/pkgs/development/idris-modules/idrisscript.nix
@@ -0,0 +1,27 @@
+{ build-idris-package
+, fetchFromGitHub
+, prelude
+, base
+, effects
+, lib
+, idris
+}: build-idris-package {
+  name = "idrisscript";
+
+  src = fetchFromGitHub {
+    owner = "idris-hackers";
+    repo = "IdrisScript";
+    rev = "d0609233956efd296ceb2b2a627c205514216aed";
+    sha256 = "1xfhdkiycjhirg6050iv1madwpg2vm4i1in4zx4510djzhvis5kc";
+  };
+
+  propagatedBuildInputs = [ prelude base ];
+
+  meta = {
+    description = "FFI Bindings to JavaScript";
+    homepage = https://github.com/idris-hackers/IdrisScript;
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ gpyh ];
+    inherit (idris.meta) platforms;
+  };
+}
diff --git a/pkgs/development/idris-modules/lightyear.nix b/pkgs/development/idris-modules/lightyear.nix
new file mode 100644
index 000000000000..f23143ba5cfb
--- /dev/null
+++ b/pkgs/development/idris-modules/lightyear.nix
@@ -0,0 +1,27 @@
+{ build-idris-package
+, fetchFromGitHub
+, prelude
+, base
+, effects
+, lib
+, idris
+}: build-idris-package {
+  name = "lightyear";
+
+  src = fetchFromGitHub {
+    owner = "ziman";
+    repo = "lightyear";
+    rev = "3d4f025a77159af3a2d12c803d783405c9b0a04b";
+    sha256 = "1cbxxhwqsn5nv1y5wzgyl61qcjsah6lz532szpg1jicwwzh748vs";
+  };
+
+  propagatedBuildInputs = [ prelude base effects ];
+
+  meta = {
+    description = "Parser combinators for Idris";
+    homepage = https://github.com/ziman/lightyear;
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ gpyh ];
+    inherit (idris.meta) platforms;
+  };
+}
diff --git a/pkgs/development/idris-modules/test.nix b/pkgs/development/idris-modules/test.nix
new file mode 100644
index 000000000000..fcb47731dda3
--- /dev/null
+++ b/pkgs/development/idris-modules/test.nix
@@ -0,0 +1,34 @@
+{ build-idris-package
+, fetchFromGitHub
+, prelude
+, base
+, effects
+, lib
+, idris
+}: build-idris-package {
+  name = "test";
+
+  src = fetchFromGitHub {
+    owner = "jfdm";
+    repo = "idris-testing";
+    rev = "24a75bb71350fd64b00b72f69daa93530b49e61a";
+    sha256 = "1k2qqz9vn9h8g4zxslx61z2g9ks5y29y3fmrlv7vawymkhcjrcl5";
+  };
+
+  propagatedBuildInputs = [ prelude base effects ];
+
+  # No suite test
+  doCheck = false;
+
+  patchPhase = ''
+    rm testparse.ipkg
+  '';
+
+  meta = {
+    description = "Testing utilities for Idris programs";
+    homepage = https://github.com/jfdm/idris-testing;
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ gpyh ];
+    inherit (idris.meta) platforms;
+  };
+}
