From: "Wesley Merkel" <ooesili@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/libreswan: use /etc/ipsec.conf as config
Date: Mon, 08 Oct 2018 03:56:02 +0000
Message-ID: <48029.patch.d20ec3716bd8@nixpkgs.nixlore.dev>
In-Reply-To: <48029@nixpkgs.nixlore.dev>
References: <48029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48029/commits/d20ec3716bd80d8d07b50cab4d26c8fd401d8e8d
X-GitHub-Login: ooesili
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that the --config flags don't actually work, because
libreswan fails to start unless the config exists at /etc/ipsec.conf as
well. The simplest solution is just to exclusively use /etc/ipsec.conf
as a config file which seems to make libreswan happy.
---
 nixos/modules/services/networking/libreswan.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/libreswan.nix b/nixos/modules/services/networking/libreswan.nix
index 280158b89f61..c5be7ea643ab 100644
--- a/nixos/modules/services/networking/libreswan.nix
+++ b/nixos/modules/services/networking/libreswan.nix
@@ -86,6 +86,7 @@ in
   config = mkIf cfg.enable {
 
     environment.systemPackages = [ pkgs.libreswan pkgs.iproute ];
+    environment.etc."ipsec.conf".source = configFile;
 
     systemd.services.ipsec = {
       description = "Internet Key Exchange (IKE) Protocol Daemon for IPsec";
@@ -101,18 +102,19 @@ in
       wants = [ "network-online.target" ];
       after = [ "network-online.target" ];
       wantedBy = [ "multi-user.target" ];
+      restartTriggers = [ configFile ];
 
       serviceConfig = {
         Type = "simple";
         Restart = "always";
         EnvironmentFile = "-${pkgs.libreswan}/etc/sysconfig/pluto";
         ExecStartPre = [
-          "${libexec}/addconn --config ${configFile} --checkconfig"
+          "${libexec}/addconn --checkconfig"
           "${libexec}/_stackmanager start"
           "${ipsec} --checknss"
           "${ipsec} --checknflog"
         ];
-        ExecStart = "${libexec}/pluto --config ${configFile} --nofork \$PLUTO_OPTIONS";
+        ExecStart = "${libexec}/pluto --nofork \$PLUTO_OPTIONS";
         ExecStop = "${libexec}/whack --shutdown";
         ExecStopPost = [
           "${pkgs.iproute}/bin/ip xfrm policy flush"
