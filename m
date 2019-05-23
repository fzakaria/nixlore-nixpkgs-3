From: "Roman Kuznetsov" <roman@kuznero.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/15] pythonPackages.mongoengine: init at 0.17.0
Date: Thu, 23 May 2019 22:12:31 +0000
Message-ID: <61977.patch.8d92d084d3a8@nixpkgs.nixlore.dev>
In-Reply-To: <61977@nixpkgs.nixlore.dev>
References: <61977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61977/commits/8d92d084d3a891a5d2057a105a3ecc643066011a
X-GitHub-Login: kuznero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mongoengine/default.nix    | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/mongoengine/default.nix

diff --git a/pkgs/development/python-modules/mongoengine/default.nix b/pkgs/development/python-modules/mongoengine/default.nix
new file mode 100644
index 000000000000..9453bf160be0
--- /dev/null
+++ b/pkgs/development/python-modules/mongoengine/default.nix
@@ -0,0 +1,38 @@
+{ stdenv
+, buildPythonPackage
+, python
+, fetchPypi
+, pymongo
+, six
+, pillow
+, blinker
+}:
+
+buildPythonPackage rec {
+  pname = "mongoengine";
+  version = "0.17.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0947qk3yiyzixyd7pm74kzfbqi17q23a0ny7sdyfc9ypqzd9894c";
+  };
+
+  buildInputs = [
+    pymongo
+    six
+    pillow
+    blinker
+  ];
+
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    description = "MongoEngine is an ORM-like layer on top of PyMongo";
+    longDescription = ''
+      MongoEngine is a Python Object-Document Mapper for working with MongoDB.
+    '';
+    license = licenses.mit;
+    maintainers = with maintainers; [ kuznero ];
+    homepage = https://github.com/MongoEngine/mongoengine;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e6b67dc0aae3..dc68113505c9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2663,6 +2663,8 @@ in {
 
   pony = callPackage ../development/python-modules/pony { };
 
+  mongoengine = callPackage ../development/python-modules/mongoengine { };
+
   flask-bootstrap = callPackage ../development/python-modules/flask-bootstrap { };
 
   flask-caching = callPackage ../development/python-modules/flask-caching { };
