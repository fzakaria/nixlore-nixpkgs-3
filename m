From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME3 screen/desktop sharing not working
Date: Tue, 16 May 2017 20:31:48 +0000
Message-ID: <25833.c301906562@nixpkgs.nixlore.dev>
In-Reply-To: <25833@nixpkgs.nixlore.dev>
References: <25833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25833#issuecomment-301906562
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought this would do:

```patch
diff --git a/nixos/modules/services/x11/desktop-managers/gnome3.nix b/nixos/modules/services/x11/desktop-managers/gnome3.nix
index a1790ccd675..f2eeb1d3ee8 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome3.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome3.nix
@@ -117,12 +117,13 @@ in {
     services.telepathy.enable = mkDefault true;
     networking.networkmanager.enable = mkDefault true;
     services.upower.enable = config.powerManagement.enable;
-    services.dbus.packages = mkIf config.services.printing.enable [ pkgs.system-config-printer ];
+    services.dbus.packages = [ pkgs.gnome3.vino ] ++ (lib.optionals config.services.printing.enable [ pkgs.system-config-printer ]);
     services.colord.enable = mkDefault true;
     services.packagekit.enable = mkDefault true;
     hardware.bluetooth.enable = mkDefault true;
     services.xserver.libinput.enable = mkDefault true; # for controlling touchpad settings via gnome control center
     services.udev.packages = [ pkgs.gnome3.gnome_settings_daemon ];
+    systemd.packages = [ pkgs.gnome3.vino ];
 
     # If gnome3 is installed, build vim for gtk3 too.
     nixpkgs.config.vim.gui = "gtk3";
```

But no:

```
mai 16 22:26:44 mini systemd[1710]: Starting Vino VNC server...
mai 16 22:26:45 mini dbus-daemon[1795]: Activating via systemd: service name='org.a11y.Bus' unit='at-spi-dbus-bus.service'
mai 16 22:26:45 mini dbus-daemon[1795]: Activation via systemd failed for unit 'at-spi-dbus-bus.service': Unit at-spi-dbus-bus.service not found.
mai 16 22:26:45 mini .vino-server-wr[12333]: Error retrieving accessibility bus address: org.freedesktop.systemd1.NoSuchUnit: Unit at-spi-dbus-bus.service not found.
mai 16 22:26:45 mini .vino-server-wr[12333]: Settings schema 'org.gnome.Vino' is not installed
mai 16 22:26:45 mini kernel: traps: .vino-server-wr[12333] trap int3 ip:7fd8235f6731 sp:7fff808816c0 error:0
mai 16 22:26:45 mini kernel:  in libglib-2.0.so.0.5000.3[7fd8235a7000+111000]
mai 16 22:26:45 mini systemd[1710]: vino-server.service: Main process exited, code=killed, status=5/TRAP
mai 16 22:26:45 mini systemd[1710]: Failed to start Vino VNC server.
``
