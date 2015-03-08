From: "Simon Jagoe" <simon@simonjagoe.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Place grin in Python 2.7 section; it is not Python 3.x compatible
Date: Sun, 08 Mar 2015 16:40:00 +0000
Message-ID: <6717.patch.ab6a03e70628@nixpkgs.nixlore.dev>
In-Reply-To: <6717@nixpkgs.nixlore.dev>
References: <6717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6717/commits/ab6a03e70628b3165d50f940af72c0d8768e5aa0
X-GitHub-Login: sjagoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3cec31f4b5a9..bedae7b00cd3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4844,8 +4844,6 @@ let
     };
   };
 
-  grin = callPackage ../development/python-modules/grin { };
-
   gyp = buildPythonPackage rec {
     rev = "1977";
     name = "gyp-r${rev}";
@@ -13047,6 +13045,8 @@ let
     };
   };
 
+  grin = callPackage ../development/python-modules/grin { };
+
   gsutil = buildPythonPackage rec {
     name = "gsutil-4.6";
     meta = {
@@ -13270,7 +13270,7 @@ let
       license = licenses.mit;
     };
   };
-  
+
   html2text = buildPythonPackage rec {
     name = "html2text-2014.12.29";
 
