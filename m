From: "Orivej Desh" <orivej@gmx.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kore: fix up
Date: Sun, 01 Oct 2017 16:53:34 +0000
Message-ID: <29989.patch.717e6ac0c55a@nixpkgs.nixlore.dev>
In-Reply-To: <29989@nixpkgs.nixlore.dev>
References: <29989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29989/commits/717e6ac0c55afb075e718a0ec01aedc5a2158420
X-GitHub-Login: JohnMH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/kore/default.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/web/kore/default.nix b/pkgs/development/web/kore/default.nix
index 28c121d62cc6..eac2046a233d 100644
--- a/pkgs/development/web/kore/default.nix
+++ b/pkgs/development/web/kore/default.nix
@@ -1,18 +1,27 @@
 { stdenv, fetchFromGitHub, openssl }:
 
-stdenv.mkDerivation {
-  name = "kore-2.0.0";
+stdenv.mkDerivation rec {
+  name = "kore-${version}";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "jorisvink";
     repo = "kore";
-    rev = "2.0.0-release";
+    rev = "${version}-release";
     sha256 = "1jjhx9gfjzpsrs7b9rgb46k6v03azrxz9fq7vkn9zyz6zvnjj614";
   };
 
   buildInputs = [ openssl ];
+
+  postPatch = ''
+    # Do not require kore to be on PATH when it launches itself as a subprocess.
+    sed -ie "s+\"kore\"+\"$out/bin/kore\"+" src/cli.c
+  '';
+
   makeFlags = [ "PREFIX=$(out)" ];
 
+  enableParallelBuilding = true;
+
   meta = with stdenv.lib; {
     description = "An easy to use web application framework for C";
     homepage = https://kore.io;
