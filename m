From: "Arda Xi" <arda@ardaxi.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] pythonPackages.foolscap: 0.6.4 -> 0.8.0
Date: Mon, 28 Dec 2015 20:46:23 +0000
Message-ID: <12004.patch.be929a3d163b@nixpkgs.nixlore.dev>
In-Reply-To: <12004@nixpkgs.nixlore.dev>
References: <12004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12004/commits/be929a3d163b4f7ce6c14d23280829ebffb7aaad
X-GitHub-Login: ArdaXi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 22abf5dd4b03..3ff498f83399 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8076,14 +8076,14 @@ in modules // {
   });
 
   foolscap = buildPythonPackage (rec {
-    name = "foolscap-0.6.4";
+    name = "foolscap-0.8.0";
 
     src = pkgs.fetchurl {
       url = "http://foolscap.lothar.com/releases/${name}.tar.gz";
-      sha256 = "16cddyk5is0gjfn0ia5n2l4lhdzvbjzlx6sfpy7ddjd3d3fq7ckl";
+      sha256 = "1jg1gdk00agzifpflcnbcfdcmdnxjdsqfal091qmjjgfaa69xd3a";
     };
 
-    propagatedBuildInputs = [ self.twisted self.pyopenssl ];
+    propagatedBuildInputs = [ self.twisted self.pyopenssl self.service_identity ];
 
     meta = {
       homepage = http://foolscap.lothar.com/;
