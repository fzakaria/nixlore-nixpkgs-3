From: "William A. Kennington III" <william@wkennington.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] libmpc: 1.0.1 -> 1.0.3
Date: Mon, 13 Apr 2015 16:25:30 +0000
Message-ID: <7363.patch.39ccf1971f46@nixpkgs.nixlore.dev>
In-Reply-To: <7363@nixpkgs.nixlore.dev>
References: <7363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7363/commits/39ccf1971f46b282472dc34196f68c893a9a6658
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libmpc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libmpc/default.nix b/pkgs/development/libraries/libmpc/default.nix
index d5fd91712638..1e8ea0ffa138 100644
--- a/pkgs/development/libraries/libmpc/default.nix
+++ b/pkgs/development/libraries/libmpc/default.nix
@@ -1,13 +1,13 @@
 { fetchurl, stdenv, gmp, mpfr }:
 let
-  version = "1.0.1";
+  version = "1.0.3";
 in
 stdenv.mkDerivation rec {
   name = "libmpc-${version}"; # to avoid clash with the MPD client
 
   src = fetchurl {
     url = "http://www.multiprecision.org/mpc/download/mpc-${version}.tar.gz";
-    sha1 = "vxg0rkyn4cs40wr2cp6bbcyr1nnijzlc";
+    sha256 = "1hzci2zrrd7v3g1jk35qindq05hbl0bhjcyyisq9z209xb3fqzb1";
   };
 
   buildInputs = [ gmp mpfr ];
