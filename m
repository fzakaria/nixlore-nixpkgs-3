From: "Alexandre Peyroux" <alex@xn--wxa.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] grammalecte: change order in python-packages.nix
Date: Sat, 10 Jun 2017 21:22:43 +0000
Message-ID: <26505.patch.fce7d5638ce0@nixpkgs.nixlore.dev>
In-Reply-To: <26505@nixpkgs.nixlore.dev>
References: <26505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26505/commits/fce7d5638ce0204dd4d15191b28a30871cc2bb13
X-GitHub-Login: apeyroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 49 +++++++++++++++---------------
 1 file changed, 25 insertions(+), 24 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8c65739cc461..480bcaa04d27 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7126,30 +7126,6 @@ in {
     };
   };
 
-  grammalecte = buildPythonPackage rec {
-    name = "grammalecte";
-    version = "v0.5.17";
-
-    src = pkgs.fetchurl {
-      url = "http://www.dicollecte.org/grammalecte/oxt/Grammalecte-fr-${version}.zip";
-      sha256 = "0ccvj8p8bwvrj8bp370dzjs16pwm755a7364lvk8bp4505n7g0b6";
-    };
-
-    preBuild = "cd ..";
-    postInstall = ''
-    mkdir $out/bin
-    cp $out/cli.py $out/bin/gramalecte
-    chmod a+rx $out/bin/gramalecte
-    '';
-
-   meta = {
-      description = "Grammalecte est un correcteur grammatical open source dédié à la langue française.";
-      homepage = "https://dicollecte.org/grammalecte/";
-      license = licenses.gpl3;
-      maintainers = with maintainers; [ apeyroux ];
-    };
-  };
-  
   grip = buildPythonPackage rec {
     version = "4.3.2";
     name = "grip-${version}";
@@ -11830,6 +11806,31 @@ in {
     };
   };
 
+  grammalecte = buildPythonPackage rec {
+    name = "grammalecte";
+    version = "v0.5.17";
+
+    src = pkgs.fetchurl {
+      url = "http://www.dicollecte.org/grammalecte/oxt/Grammalecte-fr-${version}.zip";
+      sha256 = "0ccvj8p8bwvrj8bp370dzjs16pwm755a7364lvk8bp4505n7g0b6";
+    };
+
+    preBuild = "cd ..";
+    postInstall = ''
+      mkdir $out/bin
+      cp $out/cli.py $out/bin/gramalecte
+      cp $out/server.py $out/bin/gramalected
+      chmod a+rx $out/bin/gramalecte
+      chmod a+rx $out/bin/gramalected
+    '';
+
+   meta = {
+      description = "Grammalecte est un correcteur grammatical open source dédié à la langue française.";
+      homepage = "https://dicollecte.org/grammalecte/";
+      license = licenses.gpl3;
+      maintainers = with maintainers; [ apeyroux ];
+    };
+  };
 
   greenlet = buildPythonPackage rec {
     name = "greenlet-${version}";
