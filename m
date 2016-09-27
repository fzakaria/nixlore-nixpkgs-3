From: "Langston Barrett" <langston.barrett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] idrisPackages.optparse: init at 2016-06-18
Date: Tue, 27 Sep 2016 21:33:24 +0000
Message-ID: <19018.patch.8a02ce573c0f@nixpkgs.nixlore.dev>
In-Reply-To: <19018@nixpkgs.nixlore.dev>
References: <19018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19018/commits/8a02ce573c0f55715c633fdbe66f9e72482874a8
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/idris-modules/optparse.nix | 32 +++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/development/idris-modules/optparse.nix

diff --git a/pkgs/development/idris-modules/optparse.nix b/pkgs/development/idris-modules/optparse.nix
new file mode 100644
index 000000000000..da65f399aa59
--- /dev/null
+++ b/pkgs/development/idris-modules/optparse.nix
@@ -0,0 +1,32 @@
+{ build-idris-package
+, lib
+, fetchFromGitHub
+, idris
+, base
+, bifunctors
+, effects
+, prelude
+, wl-pprint
+, lens
+}:
+
+build-idris-package {
+  name = "optparse-2016-06-18";
+
+  src = fetchFromGitHub {
+    owner = "HuwCampbell";
+    repo = "optparse-idris";
+    rev = "ad0490ff0fa0e623d03cde1f49a4adffc6f9362f";
+    sha256 = "0cyk1g7nrbphrrp8q3271lkc5sw9k15bzymqy5hxxxs7i1pj140x";
+  };
+
+  propagatedBuildInputs = [ prelude base effects lens wl-pprint bifunctors ];
+
+  meta = {
+    description = "Minimal port of optparse-applicative to idris";
+    homepage = https://github.com/HuwCampbell/optparse-idris;
+    license = lib.licenses.bsd3;
+    maintainers = [ lib.maintainers.siddharthist ];
+    inherit (idris.meta) platforms;
+  };
+}
