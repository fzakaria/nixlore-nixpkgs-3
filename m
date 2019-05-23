From: "Travis Athougies" <travis@athougies.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/80] Use 'exec' in runit services to prevent daemonization
Date: Thu, 23 May 2019 20:54:54 +0000
Message-ID: <61972.patch.7a5beba875a6@nixpkgs.nixlore.dev>
In-Reply-To: <61972@nixpkgs.nixlore.dev>
References: <61972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61972/commits/7a5beba875a6c6d2b36d5002347e4475860b2a74
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/ids.nix                     | 2 ++
 nixos/modules/services/hardware/udev.nix       | 2 +-
 nixos/modules/services/misc/nix-daemon.nix     | 2 +-
 nixos/modules/services/networking/dhcpcd.nix   | 2 +-
 nixos/modules/services/networking/openntpd.nix | 2 +-
 nixos/modules/services/system/dbus.nix         | 2 +-
 nixos/modules/services/ttys/agetty.nix         | 3 +--
 7 files changed, 8 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index 4b015d4ca755..7aedd0d7e1f8 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -332,6 +332,7 @@
       lirc = 305;
       lidarr = 306;
       kite = 307;
+      kiteuser = 308;
 
       # When adding a uid, make sure it doesn't match an existing gid. And don't use uids above 399!
 
@@ -624,6 +625,7 @@
       lirc = 305;
       lidarr = 306;
       kite = 307;
+      kiteuser = 308;
 
       # When adding a gid, make sure it doesn't match an existing
       # uid. Users and groups with the same name should have equal
diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
index 49fc81f92188..90d62be5acff 100644
--- a/nixos/modules/services/hardware/udev.nix
+++ b/nixos/modules/services/hardware/udev.nix
@@ -313,7 +313,7 @@ in
         enable = true;
       };
       script = ''
-        ${config.services.udev.package}/bin/udevd
+        exec ${config.services.udev.package}/bin/udevd
       '';
       check = ''
         exec ${config.services.udev.package}/bin/udevadm settle
diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
index 137a82d9ff3b..f42fb4ba8a12 100644
--- a/nixos/modules/services/misc/nix-daemon.nix
+++ b/nixos/modules/services/misc/nix-daemon.nix
@@ -410,7 +410,7 @@ in
       limits.nofiles = 4096;
 
       script = ''
-        nix-daemon --daemon
+        exec nix-daemon --daemon
       '';
 
       logging.enable = true;
diff --git a/nixos/modules/services/networking/dhcpcd.nix b/nixos/modules/services/networking/dhcpcd.nix
index 3e550f891a41..02052d4d8362 100644
--- a/nixos/modules/services/networking/dhcpcd.nix
+++ b/nixos/modules/services/networking/dhcpcd.nix
@@ -169,7 +169,7 @@ in
       logging.redirectStderr = true;
 
       script = ''
-        ${dhcpcd}/sbin/dhcpcd -B -w --quiet ${optionalString cfg.persistent "--persistent"} --config ${dhcpcdConf}
+        exec ${dhcpcd}/sbin/dhcpcd -B -w --quiet ${optionalString cfg.persistent "--persistent"} --config ${dhcpcdConf}
       '';
     };
 
diff --git a/nixos/modules/services/networking/openntpd.nix b/nixos/modules/services/networking/openntpd.nix
index d6300baef9d4..401b07044a42 100644
--- a/nixos/modules/services/networking/openntpd.nix
+++ b/nixos/modules/services/networking/openntpd.nix
@@ -75,7 +75,7 @@ in
       };
 
       script = ''
-        ${package}/sbin/ntpd -p ${pidFile} ${cfg.extraOptions} -d
+        exec ${package}/sbin/ntpd -p ${pidFile} ${cfg.extraOptions} -d
       '';
     };
 
diff --git a/nixos/modules/services/system/dbus.nix b/nixos/modules/services/system/dbus.nix
index f838c50c9bfd..defbb3b9bb9e 100644
--- a/nixos/modules/services/system/dbus.nix
+++ b/nixos/modules/services/system/dbus.nix
@@ -128,7 +128,7 @@ in
 
       script = ''
         mkdir -p /run/dbus/
-        ${getBin cfg.package}/bin/dbus-daemon --system --nofork --nopidfile
+        exec ${getBin cfg.package}/bin/dbus-daemon --system --nofork --nopidfile
       '';
     };
 
diff --git a/nixos/modules/services/ttys/agetty.nix b/nixos/modules/services/ttys/agetty.nix
index 55d086086d36..e5d20bd83811 100644
--- a/nixos/modules/services/ttys/agetty.nix
+++ b/nixos/modules/services/ttys/agetty.nix
@@ -96,8 +96,7 @@ in
               in {
                  logging.enable = false;
                  script = ''
-                   echo "Run getty ${name}"
-                   ${(runitGettyCmd " ${name} ${speeds} ${term.type}")}
+                   exec ${(runitGettyCmd " ${name} ${speeds} ${term.type}")}
                  '';
 #                 requires = [ "udev" ];
               };
