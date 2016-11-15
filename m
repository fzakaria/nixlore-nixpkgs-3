From: "Hendrik Bunke" <h.bunke@zbw.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.docx2txt: init at 0.6
Date: Tue, 15 Nov 2016 13:23:26 +0000
Message-ID: <20431.patch.9f3ee2f75f95@nixpkgs.nixlore.dev>
In-Reply-To: <20431@nixpkgs.nixlore.dev>
References: <20431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20431/commits/9f3ee2f75f9553473c43eb1d800c00f5a8230a5e
X-GitHub-Login: hbunke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

exclude darwin (for now)
---
 pkgs/top-level/python-packages.nix | 25 +++++++++++++++++++++++--
 1 file changed, 23 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 96c412551d26..5a2a674c86ea 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1067,7 +1067,7 @@ in {
       license = licenses.free;
     };
   } else null;
-  
+
   funcsigs = buildPythonPackage rec {
     name = "funcsigs-1.0.2";
 
@@ -6227,6 +6227,25 @@ in {
     };
   };
 
+  docx2txt = buildPythonPackage rec {
+    name = "${pname}-${version}";
+    pname = "docx2txt";
+    version = "0.6";
+
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/d/${pname}/${name}.tar.gz";
+      sha256 = "0f0kzs5mnphjnv6g21xfsjaj8fs9mgs6s849qnpq7r65fijhqx14";
+    };
+
+    meta = {
+       homepage = "https://github.com/ankushshah89/python-docx2txt";
+       description = "A python-based utility to extract text from docx files";
+       license = licenses.mit;
+       platforms = platforms.linux;
+       maintainers = with maintainers; [ hbunke ];
+    };
+  };
+
   dogpile_cache = buildPythonPackage rec {
     name = "dogpile.cache-0.5.4";
 
@@ -14379,7 +14398,7 @@ in {
       broken = true;
     };
   };
-  
+
   mock = buildPythonPackage (rec {
     name = "mock-2.0.0";
 
@@ -31210,4 +31229,6 @@ in {
       license = licenses.mit;
     };
   };
+
+
 }
