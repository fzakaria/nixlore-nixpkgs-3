From: "Ben Smith" <polynomial@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add allowedTCPPorts for opening firewall ports
Date: Sat, 03 Oct 2015 07:15:15 +0000
Message-ID: <10197.patch.0d9f7fd8b683@nixpkgs.nixlore.dev>
In-Reply-To: <10197@nixpkgs.nixlore.dev>
References: <10197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10197/commits/0d9f7fd8b683c6f73cffb3051bf4bc692f2053b5
X-GitHub-Login: polynomial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/consul.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/services/networking/consul.nix b/nixos/modules/services/networking/consul.nix
index 66838735c4da..fea22b4f5a60 100644
--- a/nixos/modules/services/networking/consul.nix
+++ b/nixos/modules/services/networking/consul.nix
@@ -94,6 +94,14 @@ in
         '';
       };
 
+      allowedTCPPorts = mkOption {
+        type = types.listOf types.int;
+        default = [];
+        description = ''
+          List of TCP ports to open in the firewall.
+        '';
+      };
+
       extraConfigFiles = mkOption {
         default = [ ];
         type = types.listOf types.str;
@@ -158,6 +166,8 @@ in
         systemPackages = with pkgs; [ consul ];
       };
 
+      networking.firewall.allowedTCPPorts = cfg.allowedTCPPorts;
+
       systemd.services.consul = {
         wantedBy = [ "multi-user.target" ];
         after = [ "network.target" ] ++ systemdDevices;
