From: =?utf-8?q?Robert_Sch=C3=BCtz?= <robert.schuetz@stud.uni-heidelberg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python.pkgs.cmdtest: use pname
Date: Fri, 14 Dec 2018 23:01:37 +0000
Message-ID: <52124.patch.b3beeab0149a@nixpkgs.nixlore.dev>
In-Reply-To: <52124@nixpkgs.nixlore.dev>
References: <52124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52124/commits/b3beeab0149a548196e489a00232a12bc1dab91e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cmdtest/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cmdtest/default.nix b/pkgs/development/python-modules/cmdtest/default.nix
index 73c05c01aedf..0d0bc3682951 100644
--- a/pkgs/development/python-modules/cmdtest/default.nix
+++ b/pkgs/development/python-modules/cmdtest/default.nix
@@ -9,7 +9,7 @@
 }:
 
 buildPythonPackage rec {
-  name = "cmdtest-${version}";
+  pname = "cmdtest";
   version = "0.32";
   disabled = isPy3k || isPyPy;
 
