From: "Florian Paul Schmidt" <mista.tapas@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/17] fix indentation
Date: Fri, 25 Sep 2015 09:37:30 +0000
Message-ID: <10052.patch.141e473db9bb@nixpkgs.nixlore.dev>
In-Reply-To: <10052@nixpkgs.nixlore.dev>
References: <10052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10052/commits/141e473db9bb278684a462e59e6257fa085188e9
X-GitHub-Login: fps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/morphis/default.nix            | 44 +++++++++----------
 1 file changed, 22 insertions(+), 22 deletions(-)

diff --git a/pkgs/applications/networking/morphis/default.nix b/pkgs/applications/networking/morphis/default.nix
index 23302708a176..579837f70237 100644
--- a/pkgs/applications/networking/morphis/default.nix
+++ b/pkgs/applications/networking/morphis/default.nix
@@ -1,31 +1,31 @@
-{ lib, fetchFromGitHub, pythonPackages, fetchurl }:
+{ lib, fetchFromGitHub, pythonPackages }:
 
 pythonPackages.buildPythonPackage rec {
-    name = "morphis-${version}";
-    version = "0.8";
-    namePrefix = "";
+  name = "morphis-${version}";
+  version = "0.8";
+  namePrefix = "";
 
-    enableParallelBuilding = true;
+  enableParallelBuilding = true;
 
-    src = fetchFromGitHub {
-        owner = "fps";
-        repo = "morphis-mirror";
-        rev = "135ac9d8101d03c83a90e6b635640c3db68190c6";
-        sha256 = "15rhjx3zlxdpyc82gpkbp0dsafcf6p734q61nywj6yx68i8jsnjn";
-    };
+  src = fetchFromGitHub {
+    owner = "fps";
+    repo = "morphis-mirror";
+    rev = "135ac9d8101d03c83a90e6b635640c3db68190c6";
+    sha256 = "15rhjx3zlxdpyc82gpkbp0dsafcf6p734q61nywj6yx68i8jsnjn";
+  };
 
-    buildInputs = [ pythonPackages.pbr ];
+  buildInputs = [ pythonPackages.pbr ];
 
-    propagatedBuildInputs = with pythonPackages; [
-        pycrypto
-        sqlalchemy9
-    ];
+  propagatedBuildInputs = with pythonPackages; [
+    pycrypto
+    sqlalchemy9
+  ];
 
-    meta = {
-        homepage = http://morph.is;
-        description = "A distributed datastore";
-        maintainers = [ "Florian Paul Schmidt <mista.tapas@gmx.net>" ];
-        platforms = lib.platforms.all;
-    };
+  meta = {
+    homepage = http://morph.is;
+    description = "A distributed datastore";
+    maintainers = [ "Florian Paul Schmidt <mista.tapas@gmx.net>" ];
+    platforms = lib.platforms.all;
+  };
 }
 
