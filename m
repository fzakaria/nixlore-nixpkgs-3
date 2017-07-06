From: "Alexandre Peyroux" <alex@xn--wxa.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] grammalecte: fix unit test failed with import ibdawg
Date: Thu, 06 Jul 2017 21:30:14 +0000
Message-ID: <27190.patch.ed5e65f5ba2d@nixpkgs.nixlore.dev>
In-Reply-To: <27190@nixpkgs.nixlore.dev>
References: <27190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27190/commits/ed5e65f5ba2d5040198595e7e9427505b6d27f7f
X-GitHub-Login: apeyroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/grammalecte/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/grammalecte/default.nix b/pkgs/development/python-modules/grammalecte/default.nix
index 961b6a78ba14..431edc7edc7a 100644
--- a/pkgs/development/python-modules/grammalecte/default.nix
+++ b/pkgs/development/python-modules/grammalecte/default.nix
@@ -17,10 +17,9 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ bottle ];
 
-  doCheck = false;
-
   preBuild = "cd ..";
   postInstall = ''
+    substitute grammalecte/spellchecker.py grammalecte/spellchecker.py --replace "import ibdawg" "from grammalecte import ibdawg"
     mkdir $out/bin
     cp $out/cli.py $out/bin/gramalecte
     cp $out/server.py $out/bin/gramalected
