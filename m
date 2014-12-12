From: "Ricardo M. Correia" <rcorreia@wizy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.scikitlearn: Enable on py3k
Date: Fri, 12 Dec 2014 02:48:57 +0000
Message-ID: <5305.patch.b772ba327e19@nixpkgs.nixlore.dev>
In-Reply-To: <5305@nixpkgs.nixlore.dev>
References: <5305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5305/commits/b772ba327e19087faff9348d44fa411ce606dabd
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f96b8cb15f98..618dfa8d4c6c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8678,8 +8678,6 @@ let
   scikitlearn = buildPythonPackage {
     name = "scikit-learn-0.15.2";
 
-    disabled = isPy3k;
-
     src = pkgs.fetchurl {
       url = "https://pypi.python.org/packages/source/s/scikit-learn/scikit-learn-0.15.2.tar.gz";
       md5 = "d9822ad0238e17b382a3c756ea94fe0d";
