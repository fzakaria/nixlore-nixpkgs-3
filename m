From: "Gavin Rogers" <gavin.m.rogers@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] added license for gmpy
Date: Sat, 20 Dec 2014 21:44:45 +0000
Message-ID: <5418.patch.8fa4120cbbcc@nixpkgs.nixlore.dev>
In-Reply-To: <5418@nixpkgs.nixlore.dev>
References: <5418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5418/commits/8fa4120cbbccb8286304ef9d866944e539a2c796
X-GitHub-Login: gavinrogers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/p2p/tribler/default.nix | 2 +-
 pkgs/development/python-modules/gmpy/default.nix     | 1 +
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/p2p/tribler/default.nix b/pkgs/applications/networking/p2p/tribler/default.nix
index db5fff1b8b08..fd157160cd6f 100644
--- a/pkgs/applications/networking/p2p/tribler/default.nix
+++ b/pkgs/applications/networking/p2p/tribler/default.nix
@@ -7,7 +7,7 @@ stdenv.mkDerivation {
   name = "tribler-${ver}";
 
   src = fetchgit {
-    url = "git://github.com/Tribler/tribler";
+    url = git://github.com/Tribler/tribler;
     rev = "v${ver}";
     sha256 = "c21fe700942df96e2f45f950d2800251e525664f0d5c39bf977a6c24499ec219";
     fetchSubmodules = true;
diff --git a/pkgs/development/python-modules/gmpy/default.nix b/pkgs/development/python-modules/gmpy/default.nix
index dcdf23312c2e..e8fec6b7bcdf 100644
--- a/pkgs/development/python-modules/gmpy/default.nix
+++ b/pkgs/development/python-modules/gmpy/default.nix
@@ -19,5 +19,6 @@ buildPythonPackage rec {
     homepage = "http://www.gmpy.org/";
     description = "gmpy is a C-coded Python extension module that provides fast multiprecision arithmetic to Python";
     platforms = stdenv.lib.platforms.unix;
+    license = stdenv.lib.license.lgpl3;
   };
 }
