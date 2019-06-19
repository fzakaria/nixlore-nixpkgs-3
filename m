From: "BadDecisionsAlex" <alex.ameen.tx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.hiredis-py: init at 1.0.0
Date: Wed, 19 Jun 2019 07:52:07 +0000
Message-ID: <63509.patch.9c24a4fc003d@nixpkgs.nixlore.dev>
In-Reply-To: <63509@nixpkgs.nixlore.dev>
References: <63509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63509/commits/9c24a4fc003d7f9fe0b7bddee578d769f12ce819
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/hiredis-py/default.nix     | 23 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/python-modules/hiredis-py/default.nix

diff --git a/pkgs/development/python-modules/hiredis-py/default.nix b/pkgs/development/python-modules/hiredis-py/default.nix
new file mode 100644
index 000000000000..ccb00706fec9
--- /dev/null
+++ b/pkgs/development/python-modules/hiredis-py/default.nix
@@ -0,0 +1,23 @@
+{ stdenv
+, fetchurl
+, buildPythonPackage
+}:
+buildPythonPackage {
+
+  pname = "hiredis-py";
+  version = "1.0.0";
+
+  src = fetchurl {
+    url = "https://files.pythonhosted.org/packages/9e/e0/c160dbdff032ffe68e4b3c576cba3db22d8ceffc9513ae63368296d1bcc8/hiredis-1.0.0.tar.gz";
+    sha256 = "e97c953f08729900a5e740f1760305434d62db9f281ac351108d6c4b5bf51795";
+  };
+
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    homepage = "http://github.com/redis/hiredis-py";
+    license = licenses.bsdOriginal;
+    description = "Python extension that wraps protocol parsing code in hiredis. It primarily speeds up parsing of multi bulk replies.";
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b693d5578cf3..3ecae94ed5a9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -480,6 +480,8 @@ in {
 
   helper = callPackage ../development/python-modules/helper { };
 
+  hiredis-py = callPackage ../development/python-modules/hiredis-py { };
+
   histbook = callPackage ../development/python-modules/histbook { };
 
   hdmedians = callPackage ../development/python-modules/hdmedians { };
