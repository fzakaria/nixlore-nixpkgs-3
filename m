From: "Michiel Leenaars" <ml.software@leenaa.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] pythonPackages.micawber: init -> 0.3.3
Date: Wed, 25 Jan 2017 21:58:11 +0000
Message-ID: <22147.patch.ff6b469a1312@nixpkgs.nixlore.dev>
In-Reply-To: <22147@nixpkgs.nixlore.dev>
References: <22147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22147/commits/ff6b469a13127e1df6b64ccd02b3419455a3091e
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b611397741a0..b52f42e67f11 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14574,6 +14574,26 @@ in {
     };
   };
 
+  micawber= self.buildPythonPackage rec {
+    pname = "micawber";
+    version = "0.3.3";
+    name = "${pname}-${version}";
+
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/m/${pname}/${name}.tar.gz";
+      sha256 = "18lna1bgzw4l3kqdi3nr1l557rj3wddrcj81x0rf8f4p87xsg9fq";
+    };
+
+    doCheck = false;
+
+    meta = {
+      description = "Small library for extracting rich content from urls";
+      homepage = "http://github.com/coleifer/micawber/";
+      license = licenses.mit;
+    };
+  };
+
+
   minimock = buildPythonPackage rec {
     version = "1.2.8";
     name = "minimock-${version}";
