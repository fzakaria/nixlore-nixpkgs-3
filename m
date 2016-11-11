From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jdom: use sha256
Date: Fri, 11 Nov 2016 20:37:27 +0000
Message-ID: <20348.patch.dc3f9cd566a5@nixpkgs.nixlore.dev>
In-Reply-To: <20348@nixpkgs.nixlore.dev>
References: <20348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20348/commits/dc3f9cd566a5ff0a8ac06f8b96d51cca4951c96c
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/java/jdom/builder.sh  | 2 +-
 pkgs/development/libraries/java/jdom/default.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/java/jdom/builder.sh b/pkgs/development/libraries/java/jdom/builder.sh
index d95feb5eeb44..dbec4b6f3e0e 100755
--- a/pkgs/development/libraries/java/jdom/builder.sh
+++ b/pkgs/development/libraries/java/jdom/builder.sh
@@ -3,4 +3,4 @@ source $stdenv/setup
 
 tar zxvf $src
 mkdir -p $out
-mv $name/* $out
+mv * $out
diff --git a/pkgs/development/libraries/java/jdom/default.nix b/pkgs/development/libraries/java/jdom/default.nix
index 9f0440f03049..99d213a01dac 100644
--- a/pkgs/development/libraries/java/jdom/default.nix
+++ b/pkgs/development/libraries/java/jdom/default.nix
@@ -6,7 +6,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = http://www.jdom.org/dist/binary/jdom-1.0.tar.gz;
-    md5 = "ce29ecc05d63fdb419737fd00c04c281";
+    sha256 = "1igmxzcy0s25zcy9vmcw0kd13lh60r0b4qg8lnp1jic33f427pxf";
   };
 
   meta = {
