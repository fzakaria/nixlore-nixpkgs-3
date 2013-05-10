From: "Nikita Ofitserov" <himikof@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webtest depends on unittest2 on python 2.x
Date: Fri, 10 May 2013 14:39:19 +0000
Message-ID: <516.patch.73c9e1706ed6@nixpkgs.nixlore.dev>
In-Reply-To: <516@nixpkgs.nixlore.dev>
References: <516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516/commits/73c9e1706ed62877457a79e223e5e138de8ce5a5
X-GitHub-Login: himikof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes its build with python 2.7.
---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fd454d3c45c4..2100cf15e8c1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4667,8 +4667,7 @@ pythonPackages = python.modules // rec {
       md5 = "a1266d4db421963fd3deb172c6689e4b";
     };
 
-    buildInputs = [ pkgs.unzip ] ++ optionals isPy26 [ pythonPackages.ordereddict
-                                                       pythonPackages.unittest2 ];
+    buildInputs = [ pkgs.unzip ] ++ optionals isPy26 [ pythonPackages.ordereddict ];
 
     # XXX: skipping two tests fails in python2.6
     doCheck = ! isPy26;
@@ -4679,6 +4678,7 @@ pythonPackages = python.modules // rec {
       six
       beautifulsoup4
       waitress
+      unittest2
       mock
       pyquery
       wsgiproxy2
