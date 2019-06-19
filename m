From: "BadDecisionsAlex" <alex.ameen.tx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.redis-py: init at 3.1.0
Date: Wed, 19 Jun 2019 20:44:25 +0000
Message-ID: <63534.patch.bb85f8e1af60@nixpkgs.nixlore.dev>
In-Reply-To: <63534@nixpkgs.nixlore.dev>
References: <63534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63534/commits/bb85f8e1af609c3b03a832ae34d9ecb6e43fecfe
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/redis-py/default.nix       | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/redis-py/default.nix

diff --git a/pkgs/development/python-modules/redis-py/default.nix b/pkgs/development/python-modules/redis-py/default.nix
new file mode 100644
index 000000000000..514bf9678616
--- /dev/null
+++ b/pkgs/development/python-modules/redis-py/default.nix
@@ -0,0 +1,31 @@
+{ stdenv
+, fetchPypi
+, buildPythonPackage
+}:
+
+buildPythonPackage rec {
+
+  pname = "redis-py";
+  version = "3.1.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "7ba8612bbfd966dea8c62322543fed0095da2834dbd5a7c124afbc617a156aa7";
+  };
+
+  # Tests require a running redis
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    # Note: this is ALMOST identical to the existing 'pythonPackages.redis'
+    #       package; except that the module name was modified to accomodate
+    #       other modules which use this alternative name. I believe that the
+    #       rationale on the part of other developers was that 'redis' was an
+    #       innapropriate name because it does not properly distinguish itself
+    #       from the actual 'redis' executable.
+    description = "Python client for Redis key-value store";
+    homepage = "https://pypi.python.org/pypi/redis/";
+    license = licenses.mit;
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b693d5578cf3..3b049b942ba9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4268,6 +4268,8 @@ in {
 
   redis = callPackage ../development/python-modules/redis { };
 
+  redis-py = callPackages ../development/python-modules/redis-py { };
+
   rednose = callPackage ../development/python-modules/rednose { };
 
   reikna = callPackage ../development/python-modules/reikna { };
