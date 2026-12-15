From: =?utf-8?q?Friedrich_Sch=C3=B6ller?= <friedrich.schoeller@spacelike.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixos/hans: start clients once the network is online
Date: Tue, 15 Dec 2026 18:48:30 +0000
Message-ID: <602901.patch.a7ed68ffd158@nixpkgs.nixlore.dev>
In-Reply-To: <602901@nixpkgs.nixlore.dev>
References: <602901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602901/commits/a7ed68ffd158beb15f70704ec5098f4bbedf3b2a
X-GitHub-Login: friedrich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Clients now wait for network-online.target instead of network.target,
so that the server's name can be resolved when they start.

Assisted-by: pi 1.10.0 (claude-opus-5-5)
---
 nixos/modules/services/networking/hans.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/hans.nix b/nixos/modules/services/networking/hans.nix
index 6bbc38b72386..b2245767ec7d 100644
--- a/nixos/modules/services/networking/hans.nix
+++ b/nixos/modules/services/networking/hans.nix
@@ -199,7 +199,8 @@ in
         name: client:
         lib.nameValuePair "hans-${name}" {
           description = "Hans client - ${name}";
-          after = [ "network.target" ];
+          wants = [ "network-online.target" ];
+          after = [ "network-online.target" ];
           wantedBy = [ "multi-user.target" ];
           serviceConfig = serviceConfig client.passwordFile [
             "-c"
