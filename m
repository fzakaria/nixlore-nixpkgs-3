From: "William Casarin" <jb55@jb55.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bitlbee-discord: set BITLBEE_DATADIR
Date: Tue, 11 Jun 2019 20:39:23 +0000
Message-ID: <62997.patch.ce3d22e55351@nixpkgs.nixlore.dev>
In-Reply-To: <62997@nixpkgs.nixlore.dev>
References: <62997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62997/commits/ce3d22e5535170de89bc0cf7586036bf93f57a50
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails otherwise

Signed-off-by: William Casarin <jb55@jb55.com>
---
 .../networking/instant-messengers/bitlbee-discord/default.nix    | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/instant-messengers/bitlbee-discord/default.nix b/pkgs/applications/networking/instant-messengers/bitlbee-discord/default.nix
index bed5b17a5ce5..73e7b74e77f7 100644
--- a/pkgs/applications/networking/instant-messengers/bitlbee-discord/default.nix
+++ b/pkgs/applications/networking/instant-messengers/bitlbee-discord/default.nix
@@ -17,6 +17,7 @@ stdenv.mkDerivation rec {
 
   preConfigure = ''
     export BITLBEE_PLUGINDIR=$out/lib/bitlbee
+    export BITLBEE_DATADIR=$out/share/bitlbee
     ./autogen.sh
   '';
 
