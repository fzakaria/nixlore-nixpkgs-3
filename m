From: "Kevin Liu" <kevin@potatofrom.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yarn: use nodejs 8.x
Date: Sun, 20 May 2018 13:32:04 +0000
Message-ID: <40815.patch.94484ffcbd8f@nixpkgs.nixlore.dev>
In-Reply-To: <40815@nixpkgs.nixlore.dev>
References: <40815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40815/commits/94484ffcbd8f77581d26dcb3c9625cba52928cef
X-GitHub-Login: kliu128
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/yarn/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/yarn/default.nix b/pkgs/development/tools/yarn/default.nix
index eefe7dcfa74a..19a326185071 100644
--- a/pkgs/development/tools/yarn/default.nix
+++ b/pkgs/development/tools/yarn/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, nodejs, fetchzip, makeWrapper }:
+{ stdenv, nodejs-8_x, fetchzip, makeWrapper }:
 
 stdenv.mkDerivation rec {
   name = "yarn-${version}";
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
     sha256 = "0bblp1jy4s9y5rpcqn40w61qwsmxr342xkcn7ykk88i7sng2cgfw";
   };
 
-  buildInputs = [makeWrapper nodejs];
+  buildInputs = [makeWrapper nodejs-8_x];
 
   installPhase = ''
     mkdir -p $out/{bin,libexec/yarn/}
