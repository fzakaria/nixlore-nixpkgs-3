From: "Daniel Goertzen" <daniel.goertzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] quote homepage values, add self as maintainer
Date: Tue, 04 Feb 2020 20:19:35 +0000
Message-ID: <79235.patch.6adf6268ae66@nixpkgs.nixlore.dev>
In-Reply-To: <79235@nixpkgs.nixlore.dev>
References: <79235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79235/commits/6adf6268ae6658dd170dae8408dcee05a402e433
X-GitHub-Login: goertzenator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                         | 6 ++++++
 pkgs/development/python-modules/freetype-py/default.nix | 4 ++--
 pkgs/development/python-modules/vispy/default.nix       | 4 ++--
 3 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 426aad99b456..7e0f92e70926 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2910,6 +2910,12 @@
     githubId = 25820499;
     name = "Roman Kretschmer";
   };
+  goertzenator = {
+    email = "daniel.goertzen@gmail.com";
+    github = "goertzenator";
+    githubId = 605072;
+    name = "Daniel Goertzen";
+  };
   goibhniu = {
     email = "cillian.deroiste@gmail.com";
     github = "cillianderoiste";
diff --git a/pkgs/development/python-modules/freetype-py/default.nix b/pkgs/development/python-modules/freetype-py/default.nix
index 52b9b2ea1fa0..71b29a54d827 100644
--- a/pkgs/development/python-modules/freetype-py/default.nix
+++ b/pkgs/development/python-modules/freetype-py/default.nix
@@ -21,9 +21,9 @@ buildPythonPackage rec {
   propagatedBuildInputs = [ freetype ];
 
   meta = with lib; {
-    homepage = https://github.com/rougier/freetype-py;
+    homepage = "https://github.com/rougier/freetype-py";
     description = "FreeType (high-level Python API)";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ goertzenator ];
   };
 }
diff --git a/pkgs/development/python-modules/vispy/default.nix b/pkgs/development/python-modules/vispy/default.nix
index fb44a4911ae4..61fb42dd2eb8 100644
--- a/pkgs/development/python-modules/vispy/default.nix
+++ b/pkgs/development/python-modules/vispy/default.nix
@@ -31,9 +31,9 @@ buildPythonPackage rec {
   doCheck = false;  # otherwise runs OSX code on linux.
 
   meta = with lib; {
-    homepage = http://vispy.org/index.html;
+    homepage = "http://vispy.org/index.html";
     description = "Interactive scientific visualization in Python";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ goertzenator ];
   };
 }
