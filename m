From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] git-quick-stats: use more idiomatic code
Date: Wed, 01 May 2019 15:44:12 +0000
Message-ID: <60649.patch.3a8e670e7364@nixpkgs.nixlore.dev>
In-Reply-To: <60649@nixpkgs.nixlore.dev>
References: <60649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60649/commits/3a8e670e7364629fbebf3a20f34735e8c637c815
X-GitHub-Login: rydnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In particular, overriding *whole* phases isn't generally a good idea,
as you may lose various default hooks.
---
 pkgs/development/tools/git-quick-stats/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/tools/git-quick-stats/default.nix b/pkgs/development/tools/git-quick-stats/default.nix
index bd41ae8e2ba6..3408b960889d 100644
--- a/pkgs/development/tools/git-quick-stats/default.nix
+++ b/pkgs/development/tools/git-quick-stats/default.nix
@@ -8,9 +8,7 @@ stdenv.mkDerivation rec {
     rev = "${version}";
     sha256 = "1px1sk7b6mjnbclsr1jn33m9k4wd8wqyw4d6w1rgj0ii29lhzmqi";
   };
-  installPhase = ''
-    PREFIX=$out make install
-  '';
+  PREFIX = builtins.placeholder "out";
   meta = with stdenv.lib; {
     homepage = "https://github.com/arzzen/git-quick-stats";
     description = "A simple and efficient way to access various statistics in git repository";
