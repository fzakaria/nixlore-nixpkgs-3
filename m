From: "Alexandre Peyroux" <alex@xn--wxa.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grammalecte: 0.5.18 -> 0.6.1
Date: Wed, 10 Jan 2018 18:32:56 +0000
Message-ID: <33714.patch.afb7129e6b2c@nixpkgs.nixlore.dev>
In-Reply-To: <33714@nixpkgs.nixlore.dev>
References: <33714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33714/commits/afb7129e6b2c8e576894346ba7cfb3214ae8f815
X-GitHub-Login: apeyroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/grammalecte/default.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/grammalecte/default.nix b/pkgs/development/python-modules/grammalecte/default.nix
index a3de4d3f7bc1..485c5b5ef073 100644
--- a/pkgs/development/python-modules/grammalecte/default.nix
+++ b/pkgs/development/python-modules/grammalecte/default.nix
@@ -7,23 +7,19 @@
 
 buildPythonPackage rec {
   pname = "grammalecte";
-  version = "0.5.18";
+  version = "0.6.1";
   name = "${pname}-${version}";
 
   src = fetchurl {
     url = "http://www.dicollecte.org/grammalecte/zip/Grammalecte-fr-v${version}.zip";
-    sha256 = "0izfsqsj8w4awhmwmn4x8wwpqsmqbnfvfafzk93i6yj0l3fn3i97";
+    sha256 = "0y2ck6pkd2p3cbjlxxvz3x5rnbg3ghfx97n13302rnab66cy4zkh";
   };
 
   propagatedBuildInputs = [ bottle ];
 
   preBuild = "cd ..";
   postInstall = ''
-    mkdir $out/bin
-    cp $out/cli.py $out/bin/gramalecte
-    cp $out/server.py $out/bin/gramalected
-    chmod a+rx $out/bin/gramalecte
-    chmod a+rx $out/bin/gramalected
+    rm $out/bin/bottle.py
   '';
 
   disabled = !isPy3k;
