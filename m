From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/29] qjson: Moved to GitHub
Date: Fri, 04 Nov 2016 02:11:48 +0000
Message-ID: <20142.patch.b054276eb484@nixpkgs.nixlore.dev>
In-Reply-To: <20142@nixpkgs.nixlore.dev>
References: <20142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20142/commits/b054276eb48414059302421e0c0cc5b2444cbfc8
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qjson/default.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/qjson/default.nix b/pkgs/development/libraries/qjson/default.nix
index e69ae5f98f7b..1d4da00bf4cf 100644
--- a/pkgs/development/libraries/qjson/default.nix
+++ b/pkgs/development/libraries/qjson/default.nix
@@ -1,11 +1,14 @@
-{ stdenv, fetchurl, cmake, qt4 }:
+{ stdenv, fetchFromGitHub, cmake, qt4 }:
 
 stdenv.mkDerivation rec {
-  name = "qjson-0.8.1";
+  version = "0.8.1";
+  name = "qjson-${version}";
 
-  src = fetchurl {
-    url = "mirror://sourceforge/qjson/${name}.tar.bz2";
-    sha256 = "1n8lr2ph08yhcgimf4q1pnkd4z15v895bsf3m68ljz14aswvakfd";
+  src = fetchFromGitHub {
+    owner = "flavio";
+    repo = "qjson";
+    rev = "${version}";
+    sha256 = "1rb3ydrhyd4bczqzfv0kqpi2mx4hlpq1k8jvnwpcmvyaypqpqg59";
   };
 
   buildInputs = [ cmake qt4 ];
