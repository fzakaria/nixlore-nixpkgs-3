From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] django: minimum supported python version for django 1.7 is 2.7
Date: Thu, 26 Mar 2015 13:10:41 +0000
Message-ID: <6999.patch.f56b17cb30be@nixpkgs.nixlore.dev>
In-Reply-To: <6999@nixpkgs.nixlore.dev>
References: <6999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6999/commits/f56b17cb30bef87651462d00852928f8b40d404c
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8281c25e4ea4..4fab5c6ae473 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3952,6 +3952,7 @@ let
   django_1_7 = buildPythonPackage rec {
     name = "Django-${version}";
     version = "1.7.7";
+    disabled = pythonOlder "2.7";
 
     src = pkgs.fetchurl {
       url = "http://www.djangoproject.com/m/releases/1.7/${name}.tar.gz";
