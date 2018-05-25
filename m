From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] squashme: fixes
Date: Fri, 25 May 2018 20:37:37 +0000
Message-ID: <41085.patch.e264c3412425@nixpkgs.nixlore.dev>
In-Reply-To: <41085@nixpkgs.nixlore.dev>
References: <41085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41085/commits/e264c341242583afc18236cae1f050a7a8e152eb
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/supervisor/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/supervisor/default.nix b/pkgs/development/python-modules/supervisor/default.nix
index 5ed7427af87c..2d2a03d37aea 100644
--- a/pkgs/development/python-modules/supervisor/default.nix
+++ b/pkgs/development/python-modules/supervisor/default.nix
@@ -11,7 +11,7 @@ buildPythonPackage rec {
     sha256 = "0wp62z9xprvz2krg02xnbwcnq6pxfq3byd8cxx8c2d8xznih28i1";
   };
 
-  buildInputs = [ mock ];
+  checkInputs = [ mock ];
 
   propagatedBuildInputs = [ meld3 ];
 
@@ -21,6 +21,7 @@ buildPythonPackage rec {
   meta = {
     description = "A system for controlling process state under UNIX";
     homepage = http://supervisord.org/;
+    license = lib.licenses.free; # http://www.repoze.org/LICENSE.txt
     maintainers = with lib.maintainers; [ zimbatm ];
   };
 }
