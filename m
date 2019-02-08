From: "Alex Ameen" <alex.ameen.tx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] rolling back lirc so it does not conflict with nixpkgs master
Date: Fri, 08 Feb 2019 15:22:50 +0000
Message-ID: <55451.patch.0a2d3b3c65a7@nixpkgs.nixlore.dev>
In-Reply-To: <55451@nixpkgs.nixlore.dev>
References: <55451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55451/commits/0a2d3b3c65a7a9171e101200e3f03e97f8d4febb
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/lirc.nix | 17 -----------------
 1 file changed, 17 deletions(-)

diff --git a/nixos/modules/services/hardware/lirc.nix b/nixos/modules/services/hardware/lirc.nix
index cc35657c6349..826e512c75d1 100644
--- a/nixos/modules/services/hardware/lirc.nix
+++ b/nixos/modules/services/hardware/lirc.nix
@@ -19,29 +19,12 @@ in {
           [lircd]
           nodaemon = False
         '';
-        default = ''
-          [lircd]
-          nodaemon        = False
-          driver          = default
-          device          = /dev/lirc0
-          output          = /run/lirc/lircd
-          pidfile         = /run/lirc/lircd.pid
-          plugindir       = ${pkgs.lirc}/lib/lirc/plugins
-          permission      = 666
-          allow-simulate  = No
-          repeat-max      = 600
-
-          [lircmd]
-          uinput          = False
-          nodaemon        = False
-        '';
         description = "LIRC default options descriped in man:lircd(8) (<filename>lirc_options.conf</filename>)";
       };
 
       configs = mkOption {
         type = types.listOf types.lines;
         description = "Configurations for lircd to load, see man:lircd.conf(5) for details (<filename>lircd.conf</filename>)";
-        default = [];
       };
 
       extraArguments = mkOption {
