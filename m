From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnsmasq module: test config on system build
Date: Thu, 18 Jan 2018 17:56:01 +0000
Message-ID: <34019.patch.5f334662e2ac@nixpkgs.nixlore.dev>
In-Reply-To: <34019@nixpkgs.nixlore.dev>
References: <34019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34019/commits/5f334662e2ace071cbe3b7835166ce77b58ff4b2
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows catching issues with the configuration earlier on
(previously config errors would only be caught at unit start time), and
reduces the chance of painful outages. The method isn't 100% reliable
(see comment) but it should be a significant improvement already.
---
 nixos/modules/services/networking/dnsmasq.nix | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/dnsmasq.nix b/nixos/modules/services/networking/dnsmasq.nix
index 91a3e54474ac..314736e4bcef 100644
--- a/nixos/modules/services/networking/dnsmasq.nix
+++ b/nixos/modules/services/networking/dnsmasq.nix
@@ -19,6 +19,22 @@ let
     ${cfg.extraConfig}
   '';
 
+  /*
+    The sed command removes stateful parts of the config that won't work in this
+    derivation.  This method should be fine, as according to dnsmasq(8) (section
+    CONFIG FILE) "the format of this file consist of one option per line". It
+    does not mention any exceptions to this rule. The only caveat is that this
+    will not catch any problems with the config file involving options that
+    contain the string /etc/, but it's better than falsely rejecting a valid
+    config file.
+  */
+  configChecked = pkgs.runCommand "dnsmasq-config-checked" {} ''
+    sed '/\/etc\//d' ${dnsmasqConf} > dnsmasq.conf
+
+    ${dnsmasq}/bin/dnsmasq --test -C dnsmasq.conf && touch $out
+    echo "dnsmasq config file: ${dnsmasqConf}"
+  '';
+
 in
 
 {
@@ -92,6 +108,8 @@ in
       description = "Dnsmasq daemon user";
     };
 
+    system.extraDependencies = [ configChecked ];
+
     systemd.services.dnsmasq = {
         description = "Dnsmasq Daemon";
         after = [ "network.target" "systemd-resolved.service" ];
@@ -102,7 +120,6 @@ in
           touch ${stateDir}/dnsmasq.leases
           chown -R dnsmasq ${stateDir}
           touch /etc/dnsmasq-{conf,resolv}.conf
-          dnsmasq --test
         '';
         serviceConfig = {
           Type = "dbus";
