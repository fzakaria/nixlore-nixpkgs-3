From: =?utf-8?q?Friedrich_Sch=C3=B6ller?= <friedrich.schoeller@spacelike.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] nixos/hans: start clients once the network is online
Date: Tue, 15 Dec 2026 18:48:29 +0000
Message-ID: <602901.patch.f9a2f520cff7@nixpkgs.nixlore.dev>
In-Reply-To: <602901@nixpkgs.nixlore.dev>
References: <602901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602901/commits/f9a2f520cff7cbc0a60abcab728665ff6e87bf2f
X-GitHub-Login: friedrich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215184829.yzVAltIjuqoq-dDfDBiWRrq0omVSQ1E78UQPoJY-_Uo@z>

Assisted-by: pi 1.10.0 (claude-opus-5-5)
---
 nixos/modules/services/networking/hans.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/hans.nix b/nixos/modules/services/networking/hans.nix
index 1c61f5930620..a3085364ec35 100644
--- a/nixos/modules/services/networking/hans.nix
+++ b/nixos/modules/services/networking/hans.nix
@@ -197,7 +197,8 @@ in
         name: client:
         lib.nameValuePair "hans-${name}" {
           description = "Hans client - ${name}";
-          after = [ "network.target" ];
+          wants = [ "network-online.target" ];
+          after = [ "network-online.target" ];
           wantedBy = [ "multi-user.target" ];
           serviceConfig = serviceConfig client.passwordFile [
             "-c"
