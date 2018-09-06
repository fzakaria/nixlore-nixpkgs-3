From: "Jon Magoon" <js.magoon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] arrayfire: fix maintainer and url string
Date: Thu, 06 Sep 2018 04:40:26 +0000
Message-ID: <46133.patch.a9563a51cac6@nixpkgs.nixlore.dev>
In-Reply-To: <46133@nixpkgs.nixlore.dev>
References: <46133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46133/commits/a9563a51cac61716fa105f87ef6c22707559a680
X-GitHub-Login: jmagoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/arrayfire/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/arrayfire/default.nix b/pkgs/development/libraries/arrayfire/default.nix
index 06801cb72bf5..1fb2263f0665 100644
--- a/pkgs/development/libraries/arrayfire/default.nix
+++ b/pkgs/development/libraries/arrayfire/default.nix
@@ -4,7 +4,7 @@ stdenv.mkDerivation rec {
   version = "3.6.1";
   name = "arrayfire-${version}";
   src = fetchurl {
-    url = "http://arrayfire.s3.amazonaws.com/3.6.1/ArrayFire-v3.6.1_Linux_x86_64.sh";
+    url = "http://arrayfire.s3.amazonaws.com/${version}/ArrayFire-v${version}_Linux_x86_64.sh";
     sha256 = "14qsdbq2yz5bmj5zg4y8sb9pybz2h41zsc3fqv9nhmfmllb004gc";
   };
 
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
   meta = with stdenv.lib; {
     description = "Multiplatform library for parallel GPU computation";
     homepage = http://www.arrayfire.com/;
-    maintainers = with maintainers; [ "jmagoon" ];
+    maintainers = with maintainers; [ jmagoon ];
     license = licenses.cc-by-40;
     platforms = platforms.linux;
   };
