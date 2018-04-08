From: =?utf-8?q?Zoran_Plesiv=C4=8Dak?= <z@plesiv.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] patchutils: fix build
Date: Sun, 08 Apr 2018 18:26:49 +0000
Message-ID: <38618.patch.56bbea74a1c5@nixpkgs.nixlore.dev>
In-Reply-To: <38618@nixpkgs.nixlore.dev>
References: <38618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38618/commits/56bbea74a1c5401393ea60d67e4aab474056febf
X-GitHub-Login: plesiv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perl needs to be present during the build, otherwise perl binaries end
up having bash as the interpreter in the shebang.
---
 pkgs/tools/text/patchutils/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/text/patchutils/default.nix b/pkgs/tools/text/patchutils/default.nix
index 75922a6c830c..4ae9927a5725 100644
--- a/pkgs/tools/text/patchutils/default.nix
+++ b/pkgs/tools/text/patchutils/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl }:
+{ stdenv, fetchurl, perl }:
 
 stdenv.mkDerivation rec {
   name = "patchutils-0.3.3";
@@ -10,6 +10,8 @@ stdenv.mkDerivation rec {
 
   patches = [ ./drop-comments.patch ]; # we would get into a cycle when using fetchpatch on this one
 
+  buildInputs = [ perl ];
+
   hardeningDisable = [ "format" ];
 
   meta = with stdenv.lib; {
