From: "William A. Kennington III" <william@wkennington.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/dnsmasq: Use the dnsmasq user instead of nobody
Date: Mon, 23 Jun 2014 04:11:24 +0000
Message-ID: <3058.patch.ed715dc78f50@nixpkgs.nixlore.dev>
In-Reply-To: <3058@nixpkgs.nixlore.dev>
References: <3058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3058/commits/ed715dc78f5093d3fa3461d6e095a38690df53e9
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/ids.nix                    | 1 +
 nixos/modules/services/networking/dnsmasq.nix | 9 +++++++++
 2 files changed, 10 insertions(+)

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index a71f5152bd15..f8d52eae3038 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -137,6 +137,7 @@
       gitolite = 127;
       znc = 128;
       polipo = 129;
+      dnsmasq = 130;
 
       # When adding a uid, make sure it doesn't match an existing gid. And don't use uids above 399!
 
diff --git a/nixos/modules/services/networking/dnsmasq.nix b/nixos/modules/services/networking/dnsmasq.nix
index 8e38b9d017a3..c95b89db8153 100644
--- a/nixos/modules/services/networking/dnsmasq.nix
+++ b/nixos/modules/services/networking/dnsmasq.nix
@@ -9,6 +9,8 @@ let
   serversParam = concatMapStrings (s: "-S ${s} ") cfg.servers;
 
   dnsmasqConf = pkgs.writeText "dnsmasq.conf" ''
+    user=dnsmasq
+    group=nogroup
     ${cfg.extraConfig}
   '';
 
@@ -55,6 +57,13 @@ in
 
   config = mkIf config.services.dnsmasq.enable {
 
+    users = {
+      extraUsers.dnsmasq = {
+        uid = config.ids.uids.dnsmasq;
+        description = "Dnsmasq daemon user";
+      };
+    };
+
     jobs.dnsmasq =
       { description = "dnsmasq daemon";
 
