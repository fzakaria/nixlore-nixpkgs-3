From: =?utf-8?q?St=C3=A9phane_Jourdois?= <sjourdois@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python: jinja2: 2.7.3 -> 2.8
Date: Sun, 08 Nov 2015 23:29:55 +0000
Message-ID: <10907.patch.a7274e3d3bd1@nixpkgs.nixlore.dev>
In-Reply-To: <10907@nixpkgs.nixlore.dev>
References: <10907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10907/commits/a7274e3d3bd18e4f330719243242d4a89bdb161d
X-GitHub-Login: sjourdois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 344e857090d4..349307a108ba 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8224,12 +8224,11 @@ let
   };
 
   jinja2 = buildPythonPackage rec {
-    name = "Jinja2-2.7.3";
+    name = "Jinja2-2.8";
 
     src = pkgs.fetchurl {
       url = "http://pypi.python.org/packages/source/J/Jinja2/${name}.tar.gz";
-      # md5 = "b9dffd2f3b43d673802fe857c8445b1a"; # provided by pypi website.
-      sha256 = "2e24ac5d004db5714976a04ac0e80c6df6e47e98c354cb2c0d82f8879d4f8fdb";
+      sha256 = "1x0v41lp5m1pjix3l46zx02b7lqp2hflgpnxwkywxynvi3zz47xw";
     };
 
     propagatedBuildInputs = with self; [ markupsafe ];
@@ -8244,7 +8243,7 @@ let
         an optional sandboxed environment.
       '';
       platforms = platforms.all;
-      maintainers = with maintainers; [ pierron garbas ];
+      maintainers = with maintainers; [ pierron garbas sjourdois ];
     };
   };
 
