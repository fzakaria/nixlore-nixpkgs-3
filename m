From: =?utf-8?q?Rostislav_Bene=C5=A1?= <r.dee.b.b@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/gdm: updating GDM systemd unit with some options from the upstream unit.
Date: Mon, 08 May 2017 19:15:38 +0000
Message-ID: <25621.patch.09c84e05ffbf@nixpkgs.nixlore.dev>
In-Reply-To: <25621@nixpkgs.nixlore.dev>
References: <25621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25621/commits/09c84e05ffbfff0e1a1dfd9be5deaed012b4e339
X-GitHub-Login: roastiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/display-managers/gdm.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
index 6c63fede857f..3597a59ea52b 100644
--- a/nixos/modules/services/x11/display-managers/gdm.nix
+++ b/nixos/modules/services/x11/display-managers/gdm.nix
@@ -110,10 +110,14 @@ in
 
     # Because sd_login_monitor_new requires /run/systemd/machines
     systemd.services.display-manager.wants = [ "systemd-machined.service" ];
-    systemd.services.display-manager.after = [ "systemd-machined.service" ];
+    systemd.services.display-manager.after = [ "systemd-machined.service" "systemd-user-sessions.service" ];
 
     systemd.services.display-manager.path = [ gnome3.gnome_session ];
 
+    systemd.services.display-manager.serviceConfig.KillMode = "mixed";
+    systemd.services.display-manager.serviceConfig.IgnoreSIGPIPE = "no";
+    systemd.services.display-manager.serviceConfig.BusName = "org.gnome.DisplayManager";
+
     services.dbus.packages = [ gdm ];
 
     systemd.user.services.dbus.wantedBy = [ "default.target" ];
