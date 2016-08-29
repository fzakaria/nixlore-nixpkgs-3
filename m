From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pythonPackages.npyscreen: init at 4.10.5
Date: Mon, 29 Aug 2016 12:15:39 +0000
Message-ID: <18084.patch.b65d5452ff8e@nixpkgs.nixlore.dev>
In-Reply-To: <18084@nixpkgs.nixlore.dev>
References: <18084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18084/commits/b65d5452ff8ebfba63734c88a2ebc0051a8bc912
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 58f2ecd24e6e..7948002f44f9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7563,6 +7563,24 @@ in modules // {
     };
   };
 
+  npyscreen = buildPythonPackage rec {
+    version = "4.10.5";
+    pname = "npyscreen";
+    name = "${pname}-${version}";
+
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/n/npyscreen/${name}.tar.gz";
+      sha256 = "0vhjwn0dan3zmffvh80dxb4x67jysvvf1imp6pk4dsfslpwy0bk2";
+    };
+
+    meta = {
+      description = "Writing user interfaces without all that ugly mucking about
+      in hyperspace";
+      homepage = http://www.npcole.com/npyscreen/;
+      license = licenses.bsd;
+    };
+  };
+
   odfpy = buildPythonPackage rec {
     version = "0.9.6";
     name = "odfpy-${version}";
