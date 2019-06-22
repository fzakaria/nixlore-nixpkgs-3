From: "Tobias Happ" <tobias.happ@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teamspeak_server: fix build
Date: Sat, 22 Jun 2019 15:31:57 +0000
Message-ID: <63660.patch.9a9c08433811@nixpkgs.nixlore.dev>
In-Reply-To: <63660@nixpkgs.nixlore.dev>
References: <63660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63660/commits/9a9c08433811e9af196324d7e1e56f92af43ab26
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes build after merged generated update of this package.
---
 .../networking/instant-messengers/teamspeak/server.nix     | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/teamspeak/server.nix b/pkgs/applications/networking/instant-messengers/teamspeak/server.nix
index fe1903af5880..542308a2f642 100644
--- a/pkgs/applications/networking/instant-messengers/teamspeak/server.nix
+++ b/pkgs/applications/networking/instant-messengers/teamspeak/server.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation {
     ];
     sha256 = if stdenv.is64bit
       then "1bzmqqqpwn6q2pvkrkkxq0ggs8crxbkwaxlggcdxjlyg95cyq8k1"
-      else "0s835dnaw662sb2v5ahqiwry0qjcpl7ff9krnhbw2iblsbqis3fj";
+      else "0p5rqwdsvbria5dzjjm5mj8vfy0zpfs669wpbwxd4g3n4vh03kyw";
   };
 
   buildInputs = [ makeWrapper ];
@@ -51,8 +51,9 @@ stdenv.mkDerivation {
       ln -s $out/lib/teamspeak/ts3server $out/bin/ts3server
       ln -s $out/lib/teamspeak/tsdnsserver $out/bin/tsdnsserver
 
-      wrapProgram $out/lib/teamspeak/ts3server --prefix LD_LIBRARY_PATH : $out/lib/teamspeak
-      wrapProgram $out/lib/teamspeak/tsdnsserver --prefix LD_LIBRARY_PATH : $out/lib/tsdnsserver
+      wrapProgram $out/lib/teamspeak/ts3server \
+        --prefix LD_LIBRARY_PATH : ${stdenv.cc.cc.lib}/${libDir} \
+        --prefix LD_LIBRARY_PATH : $out/lib/teamspeak
     '';
 
   dontStrip = true;
