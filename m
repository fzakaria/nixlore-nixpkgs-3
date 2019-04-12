From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3Packages.asyncio-pool: init at 0.5.1
Date: Fri, 12 Apr 2019 19:26:28 +0000
Message-ID: <59372.patch.30a13399cdde@nixpkgs.nixlore.dev>
In-Reply-To: <59372@nixpkgs.nixlore.dev>
References: <59372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59372/commits/30a13399cdde82442c1156fbcad5c40d28020709
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/asyncio-pool/default.nix   | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/asyncio-pool/default.nix

diff --git a/pkgs/development/python-modules/asyncio-pool/default.nix b/pkgs/development/python-modules/asyncio-pool/default.nix
new file mode 100644
index 000000000000..055428781238
--- /dev/null
+++ b/pkgs/development/python-modules/asyncio-pool/default.nix
@@ -0,0 +1,41 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+, pythonOlder
+, pytest
+, pytest-asyncio
+, async-timeout
+}:
+
+buildPythonPackage rec {
+  pname = "asyncio-pool";
+  version = "0.5.1";
+
+  src = fetchPypi {
+    pname = "asyncio_pool";
+    inherit version;
+    sha256 = "06ygc7g8hpzgwv91ic7v5vsaqr725dnwh4ysbrj91yppaq1djz5c";
+  };
+
+  checkInputs = [
+    pytest
+    pytest-asyncio
+    async-timeout
+  ];
+
+  checkPhase = ''
+    pytest tests
+  '';
+
+  # tarball missing tests
+  # https://github.com/gistart/asyncio-pool/issues/2
+  doCheck = false;
+
+  disabled = pythonOlder "3.5";
+
+  meta = with stdenv.lib; {
+    description = "Pool for asyncio with multiprocessing, threading and gevent-like interface";
+    license = licenses.mit;
+    maintainers = with maintainers; [ jtojnar ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b837acff8784..525741c89653 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -414,6 +414,8 @@ in {
 
   async_generator = callPackage ../development/python-modules/async_generator { };
 
+  asyncio-pool = callPackage ../development/python-modules/asyncio-pool { };
+
   asyncpg = callPackage ../development/python-modules/asyncpg { };
 
   asyncssh = callPackage ../development/python-modules/asyncssh { };
