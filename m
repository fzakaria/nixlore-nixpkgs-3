From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.sanic: init at 18.12.0
Date: Tue, 01 Jan 2019 14:33:19 +0000
Message-ID: <53144.patch.f91c0b06b325@nixpkgs.nixlore.dev>
In-Reply-To: <53144@nixpkgs.nixlore.dev>
References: <53144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53144/commits/f91c0b06b325eb48b18f51f4dce7bfdd9af2dc8e
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 .../python-modules/sanic/default.nix          | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/sanic/default.nix

diff --git a/pkgs/development/python-modules/sanic/default.nix b/pkgs/development/python-modules/sanic/default.nix
new file mode 100644
index 000000000000..b6ca5dd2e7a2
--- /dev/null
+++ b/pkgs/development/python-modules/sanic/default.nix
@@ -0,0 +1,37 @@
+{ stdenv, buildPythonPackage, fetchPypi, pythonOlder
+, aiofiles, websockets, multidict, ujson, uvloop, httptools
+}:
+
+let
+  # Ideally, websockets 7.0 will be supported in the future, but
+  # for now, sanic requires 6.x
+  ws = websockets.overrideAttrs (_: {
+    src = fetchPypi {
+      pname   = "websockets";
+      version = "6.0";
+      sha256  = "0v3iqdqizwxajpwasyngkhdfwfqxvh864wl2cch03cy525nrafwg";
+    };
+  });
+in
+buildPythonPackage rec {
+  pname   = "sanic";
+  version = "18.12.0";
+
+  disabled = pythonOlder "3.5";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1q1z6f5ra5ra194080ps6vld0qyjg2sg982dhkzwlmw5b3czzrac";
+  };
+
+  propagatedBuildInputs = [ aiofiles uvloop ujson ws multidict httptools ];
+
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    description = "Fast, asynchronous Python 3 webserver";
+    homepage    = https://sanicframework.org/;
+    license     = licenses.mit;
+    maintainers = with maintainers; [ thoughtpolice ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0dbbe69561b8..0d20bf2f1d51 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5143,6 +5143,8 @@ in {
 
   httptools = callPackage ../development/python-modules/httptools { };
 
+  sanic = callPackage ../development/python-modules/sanic { };
+
 });
 
 in fix' (extends overrides packages)
