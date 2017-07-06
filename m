From: "Alexandre Peyroux" <alex@xn--wxa.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] grammalecte: replace "substitute" with a patch
Date: Thu, 06 Jul 2017 21:30:15 +0000
Message-ID: <27190.patch.afbbd8441f12@nixpkgs.nixlore.dev>
In-Reply-To: <27190@nixpkgs.nixlore.dev>
References: <27190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27190/commits/afbbd8441f12aedd8d60ce449017986623754671
X-GitHub-Login: apeyroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/grammalecte/default.nix          |  2 +-
 .../python-modules/grammalecte/spellchecker.patch   | 13 +++++++++++++
 2 files changed, 14 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/grammalecte/spellchecker.patch

diff --git a/pkgs/development/python-modules/grammalecte/default.nix b/pkgs/development/python-modules/grammalecte/default.nix
index 431edc7edc7a..214371eae461 100644
--- a/pkgs/development/python-modules/grammalecte/default.nix
+++ b/pkgs/development/python-modules/grammalecte/default.nix
@@ -17,9 +17,9 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ bottle ];
 
+  patches = [ ./spellchecker.patch ];
   preBuild = "cd ..";
   postInstall = ''
-    substitute grammalecte/spellchecker.py grammalecte/spellchecker.py --replace "import ibdawg" "from grammalecte import ibdawg"
     mkdir $out/bin
     cp $out/cli.py $out/bin/gramalecte
     cp $out/server.py $out/bin/gramalected
diff --git a/pkgs/development/python-modules/grammalecte/spellchecker.patch b/pkgs/development/python-modules/grammalecte/spellchecker.patch
new file mode 100644
index 000000000000..151eaa62f4a5
--- /dev/null
+++ b/pkgs/development/python-modules/grammalecte/spellchecker.patch
@@ -0,0 +1,13 @@
+diff --git a/spellchecker.py b/spellchecker.py
+index 37ac0ea..a60b3a9 100644
+--- a/spellchecker.py
++++ b/spellchecker.py
+@@ -2,7 +2,7 @@
+ # Wrapper for the IBDAWG class.
+ # Useful to check several dictionaries at once.
+ 
+-import ibdawg
++from grammalecte import ibdawg
+ 
+ 
+ dDictionaries = {
