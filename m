From: "BadDecisionsAlex" <alex.ameen.tx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] pythonPackages.channels_redis: init at 2.4.0
Date: Wed, 19 Jun 2019 21:22:42 +0000
Message-ID: <63537.patch.4041efa7d6ec@nixpkgs.nixlore.dev>
In-Reply-To: <63537@nixpkgs.nixlore.dev>
References: <63537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63537/commits/4041efa7d6ec1e6f34cd30bfeba446c3563d4ba8
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  5 +++
 .../python-modules/channels_redis/default.nix | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 3 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/channels_redis/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 79c844ce7476..521723c7d45d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1985,6 +1985,11 @@
     github = "gridaphobe";
     name = "Eric Seidel";
   };
+  BadDecisionsAlex = {
+    email = "Alex.Ameen.TX@gmail.com";
+    github = "BadDecisionsAlex";
+    name = "Alex Ameen";
+  };
   guibert = {
     email = "david.guibert@gmail.com";
     github = "dguibert";
diff --git a/pkgs/development/python-modules/channels_redis/default.nix b/pkgs/development/python-modules/channels_redis/default.nix
new file mode 100644
index 000000000000..2237680edc88
--- /dev/null
+++ b/pkgs/development/python-modules/channels_redis/default.nix
@@ -0,0 +1,32 @@
+{ stdenv
+, fetchPypi
+, buildPythonPackage
+, redis, msgpack, channels, aioredis
+}:
+buildPythonPackage rec {
+
+  pname = "channels_redis";
+  version = "2.4.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "b7ccbcb2fd4e568c08c147891b26db59aa25d88b65af826ce7f70c815cfb91bc";
+  };
+
+  propagatedBuildInputs = [
+    redis
+    aioredis
+    msgpack
+    channels
+  ];
+
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    homepage = "http://github.com/django/channels_redis";
+    license = licenses.bsdOriginal;
+    description = "A Django Channels channel layer that uses Redis as its backing store";
+    maintainers = with maintainers; [ BadDecisionsAlex ];
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a84608cb9f1e..f276a94f4b21 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1309,6 +1309,8 @@ in {
 
   channels = callPackage ../development/python-modules/channels {};
 
+  channels_redis = callPackage ../development/python-modules/channels_redis { };
+
   cheroot = callPackage ../development/python-modules/cheroot {};
 
   chevron = callPackage ../development/python-modules/chevron {};
