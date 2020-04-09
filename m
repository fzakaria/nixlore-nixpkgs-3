From: "Euan Kemp" <euank@euank.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] nixos/k3s: add defaults for token/serveraddr
Date: Thu, 09 Apr 2020 07:55:33 +0000
Message-ID: <84783.patch.47c75b6e326b@nixpkgs.nixlore.dev>
In-Reply-To: <84783@nixpkgs.nixlore.dev>
References: <84783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84783/commits/47c75b6e326b5f36577defb5df70b3c91ee8755b
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that the assertion enforces their presence, we dont' need to use the typesystem for it.
---
 nixos/modules/services/cluster/k3s/default.nix | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
index c046bf9121da..ccdf54d128e2 100644
--- a/nixos/modules/services/cluster/k3s/default.nix
+++ b/nixos/modules/services/cluster/k3s/default.nix
@@ -30,11 +30,13 @@ in
       type = types.str;
       description = "The k3s server to connect to. This option only makes sense for an agent.";
       example = "https://10.0.0.10:6443";
+      default = "";
     };
 
     token = mkOption {
       type = types.str;
       description = "The k3s token to use when connecting to the server. This option only makes sense for an agent.";
+      default = "";
     };
 
     docker = mkOption {
@@ -61,12 +63,12 @@ in
   config = mkIf cfg.enable {
     assertions = [
       {
-        assertion = cfg.role != "agent" -> cfg.serverAddr == "";
-        message = "serverAddr should only be set if role is 'agent'";
+        assertion = cfg.role == "agent" -> cfg.serverAddr != "";
+        message = "serverAddr should be set if role is 'agent'";
       }
       {
-        assertion = cfg.role != "agent" -> cfg.token == "";
-        message = "token should only be set if role is 'agent'";
+        assertion = cfg.role == "agent" -> cfg.token != "";
+        message = "token should be set if role is 'agent'";
       }
     ];
 
@@ -74,11 +76,6 @@ in
       enable = mkDefault true;
     };
 
-    services.k3s = mkIf (cfg.role == "server") {
-      serverAddr = "";
-      token = "";
-    };
-
     systemd.services.k3s = {
       description = "k3s service";
       after = mkIf cfg.docker [ "docker.service" ];
