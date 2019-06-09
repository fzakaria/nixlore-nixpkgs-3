From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 91/92] pythonPackages.aiohttp-cors: move expression
Date: Sun, 09 Jun 2019 10:32:13 +0000
Message-ID: <62889.patch.eda6360cb9d5@nixpkgs.nixlore.dev>
In-Reply-To: <62889@nixpkgs.nixlore.dev>
References: <62889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62889/commits/eda6360cb9d5e602fe162760f6349f74600ef538
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiohttp-cors/default.nix   | 28 +++++++++++++++++++
 .../python-modules/aiohttp/cors.nix           | 28 -------------------
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 29 insertions(+), 29 deletions(-)
 create mode 100644 pkgs/development/python-modules/aiohttp-cors/default.nix
 delete mode 100644 pkgs/development/python-modules/aiohttp/cors.nix

diff --git a/pkgs/development/python-modules/aiohttp-cors/default.nix b/pkgs/development/python-modules/aiohttp-cors/default.nix
new file mode 100644
index 000000000000..00198cd27cff
--- /dev/null
+++ b/pkgs/development/python-modules/aiohttp-cors/default.nix
@@ -0,0 +1,28 @@
+{ lib, buildPythonPackage, fetchPypi, pythonOlder
+, typing, aiohttp
+}:
+
+buildPythonPackage rec {
+  pname = "aiohttp-cors";
+  version = "0.7.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0pczn54bqd32v8zhfbjfybiza6xh1szwxy6as577dn8g23bwcfad";
+  };
+
+  disabled = pythonOlder "3.5";
+
+  propagatedBuildInputs = [ aiohttp ]
+  ++ lib.optional (pythonOlder "3.5") typing;
+
+  # Requires network access
+  doCheck = false;
+
+  meta = with lib; {
+    description = "CORS support for aiohttp";
+    homepage = "https://github.com/aio-libs/aiohttp-cors";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ primeos ];
+  };
+}
diff --git a/pkgs/development/python-modules/aiohttp/cors.nix b/pkgs/development/python-modules/aiohttp/cors.nix
deleted file mode 100644
index 00198cd27cff..000000000000
--- a/pkgs/development/python-modules/aiohttp/cors.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ lib, buildPythonPackage, fetchPypi, pythonOlder
-, typing, aiohttp
-}:
-
-buildPythonPackage rec {
-  pname = "aiohttp-cors";
-  version = "0.7.0";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "0pczn54bqd32v8zhfbjfybiza6xh1szwxy6as577dn8g23bwcfad";
-  };
-
-  disabled = pythonOlder "3.5";
-
-  propagatedBuildInputs = [ aiohttp ]
-  ++ lib.optional (pythonOlder "3.5") typing;
-
-  # Requires network access
-  doCheck = false;
-
-  meta = with lib; {
-    description = "CORS support for aiohttp";
-    homepage = "https://github.com/aio-libs/aiohttp-cors";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ primeos ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 828cf517d5c8..61801eee1581 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1028,7 +1028,7 @@ in {
 
   aiohttp = callPackage ../development/python-modules/aiohttp { };
 
-  aiohttp-cors = callPackage ../development/python-modules/aiohttp/cors.nix { };
+  aiohttp-cors = callPackage ../development/python-modules/aiohttp-cors { };
 
   aiohttp-jinja2 = callPackage ../development/python-modules/aiohttp-jinja2 { };
 
