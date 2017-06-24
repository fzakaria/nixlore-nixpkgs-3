From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pythonPackages.spotipy: keep alphabetic ordering
Date: Sat, 24 Jun 2017 22:01:56 +0000
Message-ID: <26827.patch.5d5dde671e17@nixpkgs.nixlore.dev>
In-Reply-To: <26827@nixpkgs.nixlore.dev>
References: <26827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26827/commits/5d5dde671e1770b98eb739a68659e2c82b10ce63
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0cbcba33981d..bcca77de47d3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -23596,6 +23596,8 @@ in {
     };
   });
 
+  spotipy = callPackage ../development/python-modules/spotipy { };
+
   Pweave = buildPythonPackage (rec {
     name = "Pweave-0.25";
 
@@ -23624,8 +23626,6 @@ in {
     rope = if isPy3k then null else self.rope;
   };
 
-
-
   sqlalchemy = callPackage ../development/python-modules/sqlalchemy { };
 
   SQLAlchemy-ImageAttach = buildPythonPackage rec {
@@ -30444,8 +30444,6 @@ EOF
 
   gensim = callPackage  ../development/python-modules/gensim { };
 
-  spotipy = callPackage ../development/python-modules/spotipy { };
-
 });
 
 in fix' (extends overrides packages)
