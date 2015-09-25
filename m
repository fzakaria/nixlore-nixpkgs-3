From: "Florian Paul Schmidt" <mista.tapas@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/17] add initial morphis package nix
Date: Fri, 25 Sep 2015 09:37:23 +0000
Message-ID: <10052.patch.f90fcf75f88d@nixpkgs.nixlore.dev>
In-Reply-To: <10052@nixpkgs.nixlore.dev>
References: <10052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10052/commits/f90fcf75f88dc8ea906e1f0a3bd68fbad085cef2
X-GitHub-Login: fps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/morphis/default.nix            | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/applications/networking/morphis/default.nix

diff --git a/pkgs/applications/networking/morphis/default.nix b/pkgs/applications/networking/morphis/default.nix
new file mode 100644
index 000000000000..a70a9572e0ac
--- /dev/null
+++ b/pkgs/applications/networking/morphis/default.nix
@@ -0,0 +1,27 @@
+{ lib, pythonPackages, fetchurl }:
+
+pythonPackages.buildPythonPackage rec {
+  name = "morphis-${version}";
+  version = "0.8";
+  namePrefix = "";
+
+  src = fetchurl {
+    url = "https://morph.is/v${version}/morphis-${version}.tar.xz";
+    sha256 = "1wpxh5fhj8nx4yx4cvmc087cnf4iqwxf7zd7rdh2ln3pgxrjfral";
+  };
+
+  buildInputs = [ pythonPackages.pbr ];
+
+  propagatedBuildInputs = with pythonPackages; [
+      pycrypto
+      sqlalchemy
+    ];
+
+  meta = {
+    homepage = http://morph.is;
+    description = "A distributed datastore";
+    maintainers = [ lib.maintainers.madjar ];
+    platforms = lib.platforms.all;
+  };
+}
+
