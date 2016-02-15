From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] unbound service: add types to options
Date: Mon, 15 Feb 2016 03:01:13 +0000
Message-ID: <13000.patch.9ba533ee4a68@nixpkgs.nixlore.dev>
In-Reply-To: <13000@nixpkgs.nixlore.dev>
References: <13000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13000/commits/9ba533ee4a68db8afda83b6f6584424c1aee8b76
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/unbound.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
index 677cc2ce0c3a..bad0d2d4e858 100644
--- a/nixos/modules/services/networking/unbound.nix
+++ b/nixos/modules/services/networking/unbound.nix
@@ -39,26 +39,31 @@ in
 
       enable = mkOption {
         default = false;
+        type = types.bool;
         description = "Whether to enable the Unbound domain name server.";
       };
 
       allowedAccess = mkOption {
         default = ["127.0.0.0/24"];
+        type = types.listOf types.str;
         description = "What networks are allowed to use unbound as a resolver.";
       };
 
       interfaces = mkOption {
         default = [ "127.0.0.1" "::1" ];
+        type = types.listOf types.str;
         description = "What addresses the server should listen on.";
       };
 
       forwardAddresses = mkOption {
         default = [ ];
+        type = types.listOf types.str;
         description = "What servers to forward queries to.";
       };
 
       extraConfig = mkOption {
         default = "";
+        type = types.str;
         description = "Extra lines of unbound config.";
       };
 
