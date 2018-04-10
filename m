From: "baroncharlus" <baroncharlus@github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] networking/stubby.nix: clarifying idleTimeout and adding systemd target
Date: Tue, 10 Apr 2018 01:59:29 +0000
Message-ID: <38667.patch.b99e337f9790@nixpkgs.nixlore.dev>
In-Reply-To: <38667@nixpkgs.nixlore.dev>
References: <38667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38667/commits/b99e337f979099d9f679ba696462cda3ebf1ebe5
X-GitHub-Login: baroncharlus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Improving docs to note that idleTimeout is expressed in ms. Adding the
nss-lookup `before' target to the systemd service definition.
---
 nixos/modules/services/networking/stubby.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/stubby.nix b/nixos/modules/services/networking/stubby.nix
index 9caa2456234b..bdaabd82485f 100644
--- a/nixos/modules/services/networking/stubby.nix
+++ b/nixos/modules/services/networking/stubby.nix
@@ -129,7 +129,7 @@ in
       idleTimeout = mkOption {
         default = 10000;
         type = types.int;
-        description = "EDNS0 option for keepalive idle timeout.";
+        description = "EDNS0 option for keepalive idle timeout expressed in milliseconds.";
       };
 
       listenAddresses = mkOption {
@@ -184,6 +184,7 @@ in
     systemd.services.stubby = {
       description = "Stubby local DNS resolver";
       after = [ "network.target" ];
+      before = [ "nss-lookup.target" ];
       wantedBy = [ "multi-user.target" ];
 
       serviceConfig = {
