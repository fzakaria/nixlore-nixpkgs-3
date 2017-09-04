From: "volth" <volth@webmaster.ms>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proggyfonts: fix output hash
Date: Mon, 04 Sep 2017 15:46:44 +0000
Message-ID: <28979.patch.7d231c543550@nixpkgs.nixlore.dev>
In-Reply-To: <28979@nixpkgs.nixlore.dev>
References: <28979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28979/commits/7d231c54355058cc1233d7e9d693c022d4663332
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See PR #28960 for details about the problem. There is some
non-determinism surrounding copies of the Speedy/Speedy11 font, so
deleting one makes it deterministic again without losing anything.
---
 pkgs/data/fonts/proggyfonts/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/data/fonts/proggyfonts/default.nix b/pkgs/data/fonts/proggyfonts/default.nix
index 9637a6c85b02..895ef3dae0f2 100644
--- a/pkgs/data/fonts/proggyfonts/default.nix
+++ b/pkgs/data/fonts/proggyfonts/default.nix
@@ -18,6 +18,7 @@ stdenv.mkDerivation rec {
 
       cp Licence.txt $out/share/doc/$name/LICENSE
 
+      rm Speedy.pcf # duplicated as Speedy11.pcf
       for f in *.pcf; do
         gzip -c "$f" > $out/share/fonts/misc/"$f".gz
       done
@@ -33,7 +34,7 @@ stdenv.mkDerivation rec {
 
   outputHashAlgo = "sha256";
   outputHashMode = "recursive";
-  outputHash = "06jsf3rw6q4l1jrw1161h4vxa1xbvpry5x12d8sh5g7hjk88p77g";
+  outputHash = "1l1sxmzp3gcd2d32nxar6xwd1v1w18a9gfh57zmsrfpspnfbz7y1";
 
   meta = with stdenv.lib; {
     homepage = http://upperbounds.net;
