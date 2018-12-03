From: =?utf-8?q?Robert_Sch=C3=BCtz?= <robert.schuetz@stud.uni-heidelberg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] python.pkgs.pyflakes: disable tests
Date: Mon, 03 Dec 2018 11:21:06 +0000
Message-ID: <51444.patch.1b26d06e43f0@nixpkgs.nixlore.dev>
In-Reply-To: <51444@nixpkgs.nixlore.dev>
References: <51444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51444/commits/1b26d06e43f0a7e4873f545ae429a59e72d84ee0
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyflakes/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyflakes/default.nix b/pkgs/development/python-modules/pyflakes/default.nix
index d833d9a0f683..3f799c1962a8 100644
--- a/pkgs/development/python-modules/pyflakes/default.nix
+++ b/pkgs/development/python-modules/pyflakes/default.nix
@@ -11,7 +11,8 @@ buildPythonPackage rec {
 
   buildInputs = [ unittest2 ];
 
-  doCheck = !isPyPy;
+  # https://github.com/PyCQA/pyflakes/issues/386
+  doCheck = false;
 
   meta = with stdenv.lib; {
     homepage = https://launchpad.net/pyflakes;
