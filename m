From: "Mateusz Kowalczyk" <fuuzetsu@fuuzetsu.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pypi2nix: update to current git master
Date: Thu, 15 Mar 2018 18:27:50 +0000
Message-ID: <37135.patch.14aa3274ced0@nixpkgs.nixlore.dev>
In-Reply-To: <37135@nixpkgs.nixlore.dev>
References: <37135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37135/commits/14aa3274ced087a83e7635f52e46a3d0691b8663
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.8.1 is pretty old now and there are some nice commits in git
---
 pkgs/development/tools/pypi2nix/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/pypi2nix/default.nix b/pkgs/development/tools/pypi2nix/default.nix
index 70c292365abc..4f71f5ffb95e 100644
--- a/pkgs/development/tools/pypi2nix/default.nix
+++ b/pkgs/development/tools/pypi2nix/default.nix
@@ -4,13 +4,13 @@
 
 let
 
-  version = "1.8.1";
+  version = "654c36cdb69572837cc242840e71361c156fd08d";
 
   src = fetchFromGitHub {
     owner = "garbas";
     repo = "pypi2nix";
-    rev = "v${version}";
-    sha256 = "039a2ys7ijzi2sa2haa6a8lbhncvd1wfsi6gcy9vm02gi31ghzyb";
+    rev = "${version}";
+    sha256 = "1ryivm71k3vbic57f7nqxwiw7zd00hd16hnrdqvz5gw869vnkd1d";
   };
 
   click = fetchurl {
@@ -31,7 +31,7 @@ in stdenv.mkDerivation rec {
     requests
   ];
   buildInputs = [
-    pythonPackages.python pythonPackages.flake8
+    pythonPackages.python pythonPackages.flake8 pythonPackages.jinja2
     zip makeWrapper nix.out nix-prefetch-git nix-prefetch-hg
   ];
 
