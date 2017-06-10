From: "Alexandre Peyroux" <alex@xn--wxa.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] disable !py3k and add grammalected
Date: Sat, 10 Jun 2017 21:22:45 +0000
Message-ID: <26505.patch.cd4e4c06e3f8@nixpkgs.nixlore.dev>
In-Reply-To: <26505@nixpkgs.nixlore.dev>
References: <26505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26505/commits/cd4e4c06e3f82c64fa6c29c4b873f366da8c8e77
X-GitHub-Login: apeyroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9e7061a4b9f6..708211720a60 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11807,19 +11807,26 @@ in {
   };
 
   grammalecte = buildPythonPackage rec {
+    disabled = ! isPy3k;
     name = "grammalecte";
     version = "v0.5.17";
 
+    doCheck = false;
+    
     src = pkgs.fetchurl {
       url = "http://www.dicollecte.org/grammalecte/oxt/Grammalecte-fr-${version}.zip";
       sha256 = "0ccvj8p8bwvrj8bp370dzjs16pwm755a7364lvk8bp4505n7g0b6";
     };
 
+    propagatedBuildInputs = with self; [ bottle ];
+
     preBuild = "cd ..";
     postInstall = ''
       mkdir $out/bin
       cp $out/cli.py $out/bin/gramalecte
+      cp $out/server.py $out/bin/gramalected
       chmod a+rx $out/bin/gramalecte
+      chmod a+rx $out/bin/gramalected
     '';
 
    meta = {
