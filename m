From: "BadDecisionsAlex" <alex.ameen.tx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] pythonPackages.aioredis: init at 1.2.0
Date: Thu, 20 Jun 2019 00:17:50 +0000
Message-ID: <63545.patch.b3bfcfc99529@nixpkgs.nixlore.dev>
In-Reply-To: <63545@nixpkgs.nixlore.dev>
References: <63545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63545/commits/b3bfcfc9952939b40f5f19be97cde9316c75373b
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aioredis/default.nix       | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/aioredis/default.nix

diff --git a/pkgs/development/python-modules/aioredis/default.nix b/pkgs/development/python-modules/aioredis/default.nix
new file mode 100644
index 000000000000..97b8a3ffa554
--- /dev/null
+++ b/pkgs/development/python-modules/aioredis/default.nix
@@ -0,0 +1,31 @@
+{ stdenv
+, fetchPypi
+, buildPythonPackage
+, hiredis, async-timeout
+}:
+buildPythonPackage rec {
+
+  pname = "aioredis";
+  version = "1.2.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "84d62be729beb87118cf126c20b0e3f52d7a42bb7373dc5bcdd874f26f1f251a";
+  };
+
+  propagatedBuildInputs = [
+    hiredis
+    async-timeout
+  ];
+
+  # Tests rely on the presence of a redis server.
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    homepage = "http://github.com/django/channels_redis";
+    license = licenses.mit;
+    description = "asyncio (PEP 3156) Redis client library.";
+    maintainers = with maintainers; [ BadDecisionsAlex ];
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 66dff20c89ee..767a0ac04303 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -177,6 +177,8 @@ in {
 
   aioamqp = callPackage ../development/python-modules/aioamqp { };
 
+  aioredis = callPackage ../development/python-modules/aioredis { };
+
   ansicolor = callPackage ../development/python-modules/ansicolor { };
 
   anytree = callPackage ../development/python-modules/anytree {
