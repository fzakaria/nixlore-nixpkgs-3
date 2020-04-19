From: "Ivan Kozik" <ivan@ludios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.namedlist: unmark broken, mark disabled for Python 3.8
Date: Sun, 19 Apr 2020 03:36:49 +0000
Message-ID: <85533.patch.3f7a5cb2accd@nixpkgs.nixlore.dev>
In-Reply-To: <85533@nixpkgs.nixlore.dev>
References: <85533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85533/commits/3f7a5cb2accdadc4e7bd930b87112e417998ae8e
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://nix-cache.s3.amazonaws.com/log/a4mdvyjbsy157i1v97rg6avp5a8inm0g-python3.8-namedlist-1.7.drv
---
 pkgs/development/python-modules/namedlist/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/namedlist/default.nix b/pkgs/development/python-modules/namedlist/default.nix
index 0a96a9e5c8d9..bb87b4ef2549 100644
--- a/pkgs/development/python-modules/namedlist/default.nix
+++ b/pkgs/development/python-modules/namedlist/default.nix
@@ -2,12 +2,15 @@
 , buildPythonPackage
 , fetchPypi
 , pytest
+, isPy38
 }:
 
 buildPythonPackage rec {
   pname = "namedlist";
   version = "1.7";
 
+  disabled = isPy38;
+
   src = fetchPypi {
     inherit pname version;
     sha256 = "11n9c4a5ak9971awkf1g92m6mcmiprhrw98ik2cmjsqxmz73j2qr";
@@ -29,6 +32,5 @@ buildPythonPackage rec {
     homepage = https://bitbucket.org/ericvsmith/namedlist;
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ ivan ];
-    broken = true;
   };
 }
