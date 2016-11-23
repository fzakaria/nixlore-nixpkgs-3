From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] errbot-plugin-xmppbridge: fix
Date: Wed, 23 Nov 2016 17:17:57 +0000
Message-ID: <20659.patch.9b19ac1a270d@nixpkgs.nixlore.dev>
In-Reply-To: <20659@nixpkgs.nixlore.dev>
References: <20659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20659/commits/9b19ac1a270d7c8393fe17577ed6f985371b86fc
X-GitHub-Login: oida
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/errbot/plugins/xmppbridge.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/errbot/plugins/xmppbridge.nix b/pkgs/applications/networking/errbot/plugins/xmppbridge.nix
index 68277267ae0a..26ef018ec0f1 100644
--- a/pkgs/applications/networking/errbot/plugins/xmppbridge.nix
+++ b/pkgs/applications/networking/errbot/plugins/xmppbridge.nix
@@ -13,8 +13,8 @@ stdenv.mkDerivation rec {
 
   dontBuild = true;
   installPhase = ''
-    mkdir -p $out/share/errbot/plugins/xmppbridge
-    cp xmppbridge.{plug,py} $out/share/errbot/plugins/xmppbridge
+    mkdir -p $out
+    cp xmppbridge.{plug,py} $out
   '';
 
   meta = with stdenv.lib; {
