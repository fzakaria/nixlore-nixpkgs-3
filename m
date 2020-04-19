From: "Ivan Kozik" <ivan@ludios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.ludios_wpull: unmark broken, mark disabled for Python 3.8
Date: Sun, 19 Apr 2020 03:36:50 +0000
Message-ID: <85533.patch.dd2570d992fa@nixpkgs.nixlore.dev>
In-Reply-To: <85533@nixpkgs.nixlore.dev>
References: <85533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85533/commits/dd2570d992faa0ae140b01acd476583dedd9c5f7
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ludios_wpull depends on namedlist, which currently has failing tests
on Python 3.8.
---
 pkgs/development/python-modules/ludios_wpull/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ludios_wpull/default.nix b/pkgs/development/python-modules/ludios_wpull/default.nix
index 8ec06aa98d9b..6dd838ca3f4a 100644
--- a/pkgs/development/python-modules/ludios_wpull/default.nix
+++ b/pkgs/development/python-modules/ludios_wpull/default.nix
@@ -2,6 +2,7 @@
 , buildPythonPackage
 , fetchFromGitHub
 , isPy3k
+, isPy38
 , chardet
 , dnspython
 , html5-parser
@@ -16,7 +17,7 @@ buildPythonPackage rec {
   pname = "ludios_wpull";
   version = "3.0.7";
 
-  disabled = !isPy3k;
+  disabled = !isPy3k || isPy38;
 
   src = fetchFromGitHub {
     rev = version;
@@ -35,6 +36,5 @@ buildPythonPackage rec {
     homepage = https://github.com/ludios/wpull;
     license = lib.licenses.gpl3;
     maintainers = with lib.maintainers; [ ivan ];
-    broken = true;
   };
 }
