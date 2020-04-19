From: "Sirio Balmelli" <sirio@b-ad.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] howdoi: cachelib and appdirs dependencies _also_ needed for Linux.
Date: Sun, 19 Apr 2020 19:48:02 +0000
Message-ID: <85579.patch.85501cae5e6a@nixpkgs.nixlore.dev>
In-Reply-To: <85579@nixpkgs.nixlore.dev>
References: <85579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85579/commits/85501cae5e6a51b176d6af912fa8419bfa146b58
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sirio Balmelli <sirio@b-ad.ch>
---
 pkgs/development/python-modules/howdoi/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/howdoi/default.nix b/pkgs/development/python-modules/howdoi/default.nix
index 970c2025879f..c98192e9b0ab 100644
--- a/pkgs/development/python-modules/howdoi/default.nix
+++ b/pkgs/development/python-modules/howdoi/default.nix
@@ -1,5 +1,4 @@
 { lib
-, stdenv
 , buildPythonPackage
 , fetchPypi
 , six
@@ -19,8 +18,7 @@ buildPythonPackage rec {
     sha256 = "3b322668606d29d8a841c3b28c0574851f512b55c33a7ceb982b6a98d82fa3e3";
   };
 
-  propagatedBuildInputs = [ six requests-cache pygments pyquery ]
-    ++ lib.optionals stdenv.isDarwin [ cachelib appdirs ];
+  propagatedBuildInputs = [ six requests-cache pygments pyquery cachelib appdirs ];
 
   preCheck = ''
     export HOME=$(mktemp -d)
