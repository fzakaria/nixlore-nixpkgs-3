From: "Benedikt Ahle" <benedikt.ahle@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libmpc: 1.0.3. -> 1.1.0
Date: Tue, 16 Jan 2018 17:19:24 +0000
Message-ID: <33946.patch.88f2463129c7@nixpkgs.nixlore.dev>
In-Reply-To: <33946@nixpkgs.nixlore.dev>
References: <33946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33946/commits/88f2463129c7480f75aa132691d3bbba581376ce
X-GitHub-Login: benediktahle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libmpc/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/libmpc/default.nix b/pkgs/development/libraries/libmpc/default.nix
index 1bad236e0447..fabbbf88b033 100644
--- a/pkgs/development/libraries/libmpc/default.nix
+++ b/pkgs/development/libraries/libmpc/default.nix
@@ -4,14 +4,14 @@
 }:
 
 let
-  version = "1.0.3";
+  version = "1.1.0";
 in
 stdenv.mkDerivation rec {
   name = "libmpc-${version}"; # to avoid clash with the MPD client
 
   src = fetchurl {
-    url = "http://www.multiprecision.org/mpc/download/mpc-${version}.tar.gz";
-    sha256 = "1hzci2zrrd7v3g1jk35qindq05hbl0bhjcyyisq9z209xb3fqzb1";
+    url = "https://ftp.gnu.org/gnu/mpc/mpc-${version}.tar.gz";
+    sha256 = "0biwnhjm3rx3hc0rfpvyniky4lpzsvdcwhmcn7f0h4iw2hwcb1b9";
   };
 
   buildInputs = [ gmp mpfr ];
