From: "Raffael Mancini" <raffael@mancini.lu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Disabled package for python 3.4 because it's not ported yet.
Date: Fri, 24 Oct 2014 13:39:03 +0000
Message-ID: <4653.patch.84bda2b8a133@nixpkgs.nixlore.dev>
In-Reply-To: <4653@nixpkgs.nixlore.dev>
References: <4653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4653/commits/84bda2b8a1330fc58bb95c2d690ff8d8ad221f37
X-GitHub-Login: sepi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2ceca39dde70..d338b21e3888 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2603,6 +2603,7 @@ let
   poppler-qt4 = buildPythonPackage rec {
     name = "poppler-qt4-${version}";
     version = "0.18.1";
+    disabled = isPy3k;
     
     src = pkgs.fetchurl {
       url = "https://pypi.python.org/packages/source/p/python-poppler-qt4/" +
