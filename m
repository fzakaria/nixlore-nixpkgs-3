From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] eigen_5: clean up doc output
Date: Tue, 29 Dec 2026 01:02:33 +0000
Message-ID: <608758.patch.4ce3f59eec2a@nixpkgs.nixlore.dev>
In-Reply-To: <608758@nixpkgs.nixlore.dev>
References: <608758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608758/commits/4ce3f59eec2a0a49f129b29068474cb1c5c707fa
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ei/eigen_5/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/ei/eigen_5/package.nix b/pkgs/by-name/ei/eigen_5/package.nix
index f2886ad5e512..fe73ba71b604 100644
--- a/pkgs/by-name/ei/eigen_5/package.nix
+++ b/pkgs/by-name/ei/eigen_5/package.nix
@@ -63,6 +63,16 @@ stdenv.mkDerivation (finalAttrs: {
     cmake --build . -t install-doc
   '';
 
+  preFixup = lib.optionalString withDoc ''
+    # Remove ~100MB worth of junk
+    rm -rf $doc/share/doc/Eigen3/{examples,snippets,special_examples,}/CMakeFiles
+    find $doc -name "cmake_install.cmake" -delete
+    find $doc -name "Makefile" -delete
+    rm $doc/share/doc/Eigen3/html/eigen-doc.tgz
+    # Ensure that all examples have source file + executable + example output
+    cp ../doc/examples/*.cpp $doc/share/doc/Eigen3/examples
+  '';
+
   # tests are super long and mostly flaky
   doCheck = false;
 
