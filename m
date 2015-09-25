From: "Florian Paul Schmidt" <mista.tapas@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/17] fix the package a little
Date: Fri, 25 Sep 2015 09:37:28 +0000
Message-ID: <10052.patch.c6f328743bdb@nixpkgs.nixlore.dev>
In-Reply-To: <10052@nixpkgs.nixlore.dev>
References: <10052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10052/commits/c6f328743bdb989e0bd73ba83a5afe78639eb680
X-GitHub-Login: fps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/morphis/default.nix            | 41 +++++++++----------
 1 file changed, 20 insertions(+), 21 deletions(-)

diff --git a/pkgs/applications/networking/morphis/default.nix b/pkgs/applications/networking/morphis/default.nix
index 2a33e1730587..23302708a176 100644
--- a/pkgs/applications/networking/morphis/default.nix
+++ b/pkgs/applications/networking/morphis/default.nix
@@ -1,32 +1,31 @@
 { lib, fetchFromGitHub, pythonPackages, fetchurl }:
 
 pythonPackages.buildPythonPackage rec {
-  name = "morphis-${version}";
-  version = "0.8";
-  namePrefix = "";
+    name = "morphis-${version}";
+    version = "0.8";
+    namePrefix = "";
 
-  enableParallelBuilding = true;
+    enableParallelBuilding = true;
 
-  src = fetchFromGitHub {
-    owner = "fps";
-    repo = "morphis-mirror";
-    rev = "88259977d63492475cf28f0305ecaa508f4cefaa";
-    sha256 = "15c8wpwz877y5gnqghwiq0cc544mshw8ipwla47i9nk9nmkwq0jr";
-  };
+    src = fetchFromGitHub {
+        owner = "fps";
+        repo = "morphis-mirror";
+        rev = "135ac9d8101d03c83a90e6b635640c3db68190c6";
+        sha256 = "15rhjx3zlxdpyc82gpkbp0dsafcf6p734q61nywj6yx68i8jsnjn";
+    };
 
-  buildInputs = [ pythonPackages.pbr ];
+    buildInputs = [ pythonPackages.pbr ];
 
-  propagatedBuildInputs = with pythonPackages; [
-      pycrypto
-      sqlalchemy9
-      cython
+    propagatedBuildInputs = with pythonPackages; [
+        pycrypto
+        sqlalchemy9
     ];
 
-  meta = {
-    homepage = http://morph.is;
-    description = "A distributed datastore";
-    maintainers = [ "Florian Paul Schmidt <mista.tapas@gmx.net>" ];
-    platforms = lib.platforms.all;
-  };
+    meta = {
+        homepage = http://morph.is;
+        description = "A distributed datastore";
+        maintainers = [ "Florian Paul Schmidt <mista.tapas@gmx.net>" ];
+        platforms = lib.platforms.all;
+    };
 }
 
