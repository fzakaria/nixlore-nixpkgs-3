From: "montag451" <montag451@laposte.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Fix build failure with Python 2
Date: Sun, 14 Apr 2019 11:07:57 +0000
Message-ID: <59463.patch.7a7ec744d7fb@nixpkgs.nixlore.dev>
In-Reply-To: <59463@nixpkgs.nixlore.dev>
References: <59463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59463/commits/7a7ec744d7fbd7c29b61978c0ad760b7935d6505
X-GitHub-Login: montag451
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/annexremote/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/annexremote/default.nix b/pkgs/development/python-modules/annexremote/default.nix
index f37fa10757ea..f07f05b98843 100644
--- a/pkgs/development/python-modules/annexremote/default.nix
+++ b/pkgs/development/python-modules/annexremote/default.nix
@@ -1,7 +1,9 @@
 { lib
+, isPy3k
 , buildPythonPackage
 , fetchFromGitHub
 , future
+, mock
 , nose
 }:
 
@@ -20,7 +22,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ future ];
 
-  checkInputs = [ nose ];
+  checkInputs = [ nose ] ++ lib.optional (!isPy3k) mock;
   checkPhase = "nosetests -v";
 
   meta = with lib; {
