From: "BadDecisionsAlex" <alex.ameen.tx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] pythonPackages.channels_redis: init at 2.4.0
Date: Thu, 20 Jun 2019 00:17:51 +0000
Message-ID: <63545.patch.04e0eea3fea4@nixpkgs.nixlore.dev>
In-Reply-To: <63545@nixpkgs.nixlore.dev>
References: <63545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63545/commits/04e0eea3fea49deb78fdc1acb5b87874af61637f
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/channels_redis/default.nix | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/channels_redis/default.nix

diff --git a/pkgs/development/python-modules/channels_redis/default.nix b/pkgs/development/python-modules/channels_redis/default.nix
new file mode 100644
index 000000000000..b88ffbc9f3d0
--- /dev/null
+++ b/pkgs/development/python-modules/channels_redis/default.nix
@@ -0,0 +1,41 @@
+{ stdenv
+, fetchFromGitHub
+, buildPythonPackage
+, redis, msgpack, channels, aioredis, async_generator, pytest
+}:
+buildPythonPackage rec {
+
+  pname = "channels_redis";
+  version = "2.4.0";
+
+  src = fetchFromGitHub {
+    owner = "django";
+    repo = pname;
+    rev = version;
+    sha256 = "05niaqjv790mnrvca26kbnvb50fgnk2zh0k4np60cn6ilp4nl0kc";
+  };
+
+
+  propagatedBuildInputs = [
+    redis
+    aioredis
+    msgpack
+    channels
+  ];
+
+  checkInputs = [ pytest async_generator ];
+  checkPhase = ''
+    # Ensure tests are running against installed packages.
+    mv channels_redis channels_redis.hidden
+    # test_double_receive expects a redis server running.
+    pytest tests/ -k "not test_double_receive"
+  '';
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
index 767a0ac04303..331f67ae9003 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1311,6 +1311,8 @@ in {
 
   channels = callPackage ../development/python-modules/channels {};
 
+  channels_redis = callPackage ../development/python-modules/channels_redis { };
+
   cheroot = callPackage ../development/python-modules/cheroot {};
 
   chevron = callPackage ../development/python-modules/chevron {};
