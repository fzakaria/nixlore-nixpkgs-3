From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] pythonPackages.qtconsole: build on darwin
Date: Mon, 10 Dec 2018 21:28:00 +0000
Message-ID: <51846.patch.97ec7a9ab9ec@nixpkgs.nixlore.dev>
In-Reply-To: <51846@nixpkgs.nixlore.dev>
References: <51846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51846/commits/97ec7a9ab9ec7b86a243d775c8c140db3055c492
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: d7ef9a71071 ('python36Packages.qtconsole: 4.4.2 -> 4.4.3')
---
 pkgs/development/python-modules/qtconsole/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/qtconsole/default.nix b/pkgs/development/python-modules/qtconsole/default.nix
index ef322bd79804..07b5a3169614 100644
--- a/pkgs/development/python-modules/qtconsole/default.nix
+++ b/pkgs/development/python-modules/qtconsole/default.nix
@@ -31,7 +31,7 @@ buildPythonPackage rec {
     description = "Jupyter Qt console";
     homepage = http://jupyter.org/;
     license = lib.licenses.bsd3;
-    platforms = lib.platforms.linux; # fails on Darwin
+    platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ fridh ];
   };
 }
