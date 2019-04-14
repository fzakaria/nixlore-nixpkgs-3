From: "montag451" <montag451@laposte.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Address @dotlambda remarks
Date: Sun, 14 Apr 2019 11:07:55 +0000
Message-ID: <59463.patch.5cc82aaa6384@nixpkgs.nixlore.dev>
In-Reply-To: <59463@nixpkgs.nixlore.dev>
References: <59463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59463/commits/5cc82aaa6384092bce08bdbb6a3ffa6541aa46b6
X-GitHub-Login: montag451
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/annexremote/default.nix    | 22 ++++++++++++-------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/annexremote/default.nix b/pkgs/development/python-modules/annexremote/default.nix
index c6148feee059..22fcf6c12ffa 100644
--- a/pkgs/development/python-modules/annexremote/default.nix
+++ b/pkgs/development/python-modules/annexremote/default.nix
@@ -1,23 +1,29 @@
-{ stdenv
+{ lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , future
+, nose
 }:
 
 buildPythonPackage rec {
   pname = "annexremote";
   version = "1.3.1";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "058d39fd59db165f0014601da1ba9ecde7614de87eef3061e9ea0b1dd096a9cd";
+  src = fetchFromGitHub {
+    rev = "v${version}";
+    owner = "Lykos153";
+    repo = "AnnexRemote";
+    sha256 = "13ny7h41430pi9393dw3qgwxvzcxacapjsw0d3vjm7lc4h566alq";
   };
 
   propagatedBuildInputs = [ future ];
 
-  meta = with stdenv.lib; {
-    description = "git annex special remotes made easy";
-    homepage = https://pypi.org/project/annexremote/;
+  checkInputs = [ nose ];
+  checkPhase = "nosetests -v";
+
+  meta = with lib; {
+    description = "Helper module to easily develop git-annex remotes";
+    homepage = https://github.com/Lykos153/AnnexRemote;
     license = licenses.gpl3;
     maintainers = with maintainers; [ montag451 ];
   };
