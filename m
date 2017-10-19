From: "David Asabina" <vid@bina.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yarn: 1.0.1 -> 1.2.1
Date: Thu, 19 Oct 2017 12:55:57 +0000
Message-ID: <30578.patch.6f935aadfe7d@nixpkgs.nixlore.dev>
In-Reply-To: <30578@nixpkgs.nixlore.dev>
References: <30578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30578/commits/6f935aadfe7d589580915261a24f75cb997fb237
X-GitHub-Login: vidbina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/yarn/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/yarn/default.nix b/pkgs/development/tools/yarn/default.nix
index 0e66727ab1df..feeac616d6fc 100644
--- a/pkgs/development/tools/yarn/default.nix
+++ b/pkgs/development/tools/yarn/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, nodejs, fetchzip, makeWrapper }:
+{ stdenv, nodejs-8_x, fetchzip, makeWrapper }:
 
 stdenv.mkDerivation rec {
   name = "yarn-${version}";
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
     sha256 = "0jsaszykgmli503jgwdk79qks44krjgjr0qmizh3y7z4lplqdjip";
   };
 
-  buildInputs = [makeWrapper nodejs];
+  buildInputs = [makeWrapper nodejs-8_x];
 
   installPhase = ''
     mkdir -p $out/{bin,libexec/yarn/}
