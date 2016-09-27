From: "Langston Barrett" <langston.barrett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] idrisPackages.bifunctors: init at 2016-08-10
Date: Tue, 27 Sep 2016 21:33:23 +0000
Message-ID: <19018.patch.5d63ea89dbbe@nixpkgs.nixlore.dev>
In-Reply-To: <19018@nixpkgs.nixlore.dev>
References: <19018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19018/commits/5d63ea89dbbec9cbaef4244a6c09fae7371b6759
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/idris-modules/bifunctors.nix | 40 +++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/development/idris-modules/bifunctors.nix

diff --git a/pkgs/development/idris-modules/bifunctors.nix b/pkgs/development/idris-modules/bifunctors.nix
new file mode 100644
index 000000000000..c1db7a02cd03
--- /dev/null
+++ b/pkgs/development/idris-modules/bifunctors.nix
@@ -0,0 +1,40 @@
+{ build-idris-package, fetchFromGitHub, lib, idris, base, prelude }:
+
+# There's another partially maintained package at
+# https://github.com/HuwCampbell/Idris-Bifunctors
+build-idris-package {
+  name = "bifunctors-2016-08-10";
+
+  src = fetchFromGitHub {
+    owner = "japesinator";
+    repo = "Idris-Bifunctors";
+    rev = "18d579341956abf240ab1470306a817e4aaf5e56";
+    sha256 = "12jrwifdc6yznf4g2qz7c8bjcp93bf8x25yadvp6ccx1vyid1a67";
+  };
+
+  propagatedBuildInputs = [ prelude base ];
+
+  buildPhase = ''
+      ${idris}/bin/idris --build bifunctors.ipkg
+  '';
+
+  checkPhase = ''
+      export PATH=$PATH:${idris}/bin
+      sh test.sh
+  '';
+
+  installPhase = ''
+      ${idris}/bin/idris --install bifunctors.ipkg
+  '';
+
+  meta = {
+    description = "A small bifunctor library for idris";
+    longDescription = ''
+      This is a bifunctor library for idris based off the excellent Haskell
+      Bifunctors package from Edward Kmett.
+    '';
+    homepage = https://github.com/japesinator/Idris-Bifunctors;
+    license = lib.licenses.bsd3;
+    inherit (idris.meta) platforms;
+  };
+}
