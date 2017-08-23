From: "Philipp Middendorf" <middendorf@plapadoo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonpackages.thrift: 0.9.3 -> 0.10.0
Date: Wed, 23 Aug 2017 14:42:24 +0000
Message-ID: <28507.patch.cc88eb54a3b3@nixpkgs.nixlore.dev>
In-Reply-To: <28507@nixpkgs.nixlore.dev>
References: <28507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28507/commits/cc88eb54a3b3470e3d3e95076da266e30636a001
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e14cd9303945..24bd35ffc228 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -26836,16 +26836,18 @@ EOF
 
   thrift = buildPythonPackage rec {
     name = "thrift-${version}";
-    version = "0.9.3";
+    version = "0.10.0";
 
     src = pkgs.fetchurl {
-      url = "mirror://pypi/t/thrift/${name}.tar.gz";
-      sha256 = "dfbc3d3bd19d396718dab05abaf46d93ae8005e2df798ef02e32793cd963877e";
+      url = "mirror://pypi/t/thrift/${name}.zip";
+      sha256 = "029jcdjdiw7pm1dllcvw3r4cg8542pf21yzr0fpnj49jan8w1xmp";
     };
 
     # No tests. Breaks when not disabling.
     doCheck = false;
 
+    propagatedBuildInputs = [ self.six ];
+
     meta = {
       description = "Python bindings for the Apache Thrift RPC system";
       homepage = http://thrift.apache.org/;
