From: "Thomas Bereknyei" <tomberek@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Some documentation
Date: Wed, 25 Dec 2013 07:37:55 +0000
Message-ID: <1407.patch.18211011dc8d@nixpkgs.nixlore.dev>
In-Reply-To: <1407@nixpkgs.nixlore.dev>
References: <1407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1407/commits/18211011dc8dfa44e4b01b4772704f7247f7504f
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/kippo.nix |  9 +++++--
 pkgs/servers/kippo/default.nix              | 29 ++++++++++++++++++---
 2 files changed, 33 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/networking/kippo.nix b/nixos/modules/services/networking/kippo.nix
index 4f47bb1e7ae7..76dd66013ba7 100644
--- a/nixos/modules/services/networking/kippo.nix
+++ b/nixos/modules/services/networking/kippo.nix
@@ -1,6 +1,11 @@
 # NixOS module for kippo honeypot ssh server
-# This is somewhat jumbled together. There is no "easy_install" for kippo,
-# and there isn't a way to regenerate the twistd plugin cache.
+# See all the options for configuration details.
+#
+# Default port is 2222. Recommend using something like this for port redirection to default SSH port:
+# networking.firewall.extraCommands = ''
+#      iptables -t nat -A PREROUTING -i IN_IFACE -p tcp --dport 22 -j REDIRECT --to-port 2222'';
+#
+# Lastly: use this service at your own risk. I am working on a way to run this inside a VM.
 { pkgs, config, ... }:
 with pkgs.lib;
 let
diff --git a/pkgs/servers/kippo/default.nix b/pkgs/servers/kippo/default.nix
index c0af91c90763..cadf6e716917 100644
--- a/pkgs/servers/kippo/default.nix
+++ b/pkgs/servers/kippo/default.nix
@@ -1,6 +1,29 @@
 # This is the installation portion of kippo.
-# Use the services.kippo options to properly configure
-# or manually copy the proper filesystems to /var/lib/kippo.
+# This is somewhat jumbled together. There is no "easy_install" for kippo,
+# and there isn't a way to regenerate the twistd plugin cache.
+#
+# Use the services.kippo options to properly configure if on NixOS.
+# On other platforms there is a problem with hardcoded paths.
+# Your best bet is to change kippo source to customise
+# or manually copy the proper filesystems.
+# At a minimum the following are required in  /var/lib/kippo:
+#     honeyfs/
+#     fs.pickle
+#     data/
+#     txtcmds/
+#
+# There is also benefit in preparing /var/log/kippo
+#     tty/
+#     dl/
+#
+# Most of these files need read/write permissions.
+#
+# Read only files: kippo.tac and kippo.cfg
+#
+# Execution may look like this:
+# twistd -y kippo.tac --syslog --pidfile=kippo.pid
+#
+# Use this package at your own risk.
 
 {stdenv, pkgs, config, fetchurl, ... }:
 
@@ -35,7 +58,7 @@ stdenv.mkDerivation rec {
         Default port is 2222. Recommend using something like this for port redirection to default SSH port:
         networking.firewall.extraCommands = '''
         iptables -t nat -A PREROUTING -i IN_IFACE -p tcp --dport 22 -j REDIRECT --to-port 2222''' '';
-      license = self.stdenv.lib.licenses.bsd3;
+      license = stdenv.lib.licenses.bsd3;
       platforms = pkgs.stdenv.lib.platforms.linux;
       maintainers = pkgs.stdenv.lib.maintainers.tomberek;
     };
