From: "Patrick Chilton" <chpatrick@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gnome-flashback: add option to replace gnome-screensaver with xscreensaver
Date: Thu, 26 Dec 2019 15:59:40 +0000
Message-ID: <76540.patch.53fe2111aa04@nixpkgs.nixlore.dev>
In-Reply-To: <76540@nixpkgs.nixlore.dev>
References: <76540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76540/commits/53fe2111aa04ee4f940eb792e689d7967eeddfca
X-GitHub-Login: chpatrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/desktop-managers/gnome3.nix  |  23 +-
 pkgs/desktops/gnome-3/default.nix             |   8 +-
 .../gnome-3/misc/gnome-flashback/default.nix  |  18 +-
 .../gnome-xscreensaver/default.nix            |  41 ++++
 .../gnome-xscreensaver/gnomexscreensaver.py   | 213 ++++++++++++++++++
 .../gnome-xscreensaver/setup.py               |  12 +
 6 files changed, 304 insertions(+), 11 deletions(-)
 create mode 100644 pkgs/desktops/gnome-3/misc/gnome-screensaver/gnome-xscreensaver/default.nix
 create mode 100644 pkgs/desktops/gnome-3/misc/gnome-screensaver/gnome-xscreensaver/gnomexscreensaver.py
 create mode 100644 pkgs/desktops/gnome-3/misc/gnome-screensaver/gnome-xscreensaver/setup.py

diff --git a/nixos/modules/services/x11/desktop-managers/gnome3.nix b/nixos/modules/services/x11/desktop-managers/gnome3.nix
index 6d9bd284bc72..b3c44cd26324 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome3.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome3.nix
@@ -52,6 +52,7 @@ let
     '';
 
   flashbackEnabled = cfg.flashback.enableMetacity || length cfg.flashback.customSessions > 0;
+  flashbackPkg = if cfg.flashback.useXscreensaver then pkgs.gnome3.gnome-flashback-xscreensaver else pkgs.gnome3.gnome-flashback;
 
 in
 
@@ -126,6 +127,8 @@ in
           default = [];
           description = "Other GNOME Flashback sessions to enable.";
         };
+
+        useXscreensaver = mkEnableOption "Use xscreensaver instead of the deprecated gnome-screensaver.";
       };
     };
 
@@ -172,30 +175,40 @@ in
 
     (mkIf flashbackEnabled {
       services.xserver.displayManager.sessionPackages =  map
-        (wm: pkgs.gnome3.gnome-flashback.mkSessionForWm {
+        (wm: flashbackPkg.mkSessionForWm {
           inherit (wm) wmName wmLabel wmCommand;
+          withScreenSaverProxy = !cfg.flashback.useXscreensaver;
         }) (optional cfg.flashback.enableMetacity {
               wmName = "metacity";
               wmLabel = "Metacity";
               wmCommand = "${pkgs.gnome3.metacity}/bin/metacity";
             } ++ cfg.flashback.customSessions);
 
-      security.pam.services.gnome-screensaver = {
-        enableGnomeKeyring = true;
-      };
-
       systemd.packages = with pkgs.gnome3; [
         gnome-flashback
       ] ++ (map
         (wm: gnome-flashback.mkSystemdTargetForWm {
           inherit (wm) wmName;
         }) cfg.flashback.customSessions);
+    })
+
+    (mkIf (flashbackEnabled && !cfg.flashback.useXscreensaver) {
+      security.pam.services.gnome-screensaver = {
+        enableGnomeKeyring = true;
+      };
+
 
       services.dbus.packages = [
         pkgs.gnome3.gnome-screensaver
       ];
     })
 
+    (mkIf (flashbackEnabled && cfg.flashback.useXscreensaver) {
+      services.dbus.packages = [
+        pkgs.gnome3.gnome-screensaver-xscreensaver
+      ];
+    })
+
     (mkIf serviceCfg.core-os-services.enable {
       hardware.bluetooth.enable = mkDefault true;
       hardware.pulseaudio.enable = mkDefault true;
diff --git a/pkgs/desktops/gnome-3/default.nix b/pkgs/desktops/gnome-3/default.nix
index c7c26cec7c3c..b5a776bd26a9 100644
--- a/pkgs/desktops/gnome-3/default.nix
+++ b/pkgs/desktops/gnome-3/default.nix
@@ -267,11 +267,15 @@ lib.makeScope pkgs.newScope (self: with self; {
 
   gnome-applets = callPackage ./misc/gnome-applets { };
 
-  gnome-flashback = callPackage ./misc/gnome-flashback { };
-
   gnome-panel = callPackage ./misc/gnome-panel { };
 
   gnome-screensaver = callPackage ./misc/gnome-screensaver { };
+  gnome-screensaver-xscreensaver = pkgs.python3Packages.callPackage ./misc/gnome-screensaver/gnome-xscreensaver { };
+
+  gnome-flashback = callPackage ./misc/gnome-flashback { };
+  gnome-flashback-xscreensaver = callPackage ./misc/gnome-flashback {
+    gnome-screensaver = gnome-screensaver-xscreensaver;
+  };
 
   gnome-tweaks = callPackage ./misc/gnome-tweaks { };
 
diff --git a/pkgs/desktops/gnome-3/misc/gnome-flashback/default.nix b/pkgs/desktops/gnome-3/misc/gnome-flashback/default.nix
index c1791ee5bbdc..24bb4426cd36 100644
--- a/pkgs/desktops/gnome-3/misc/gnome-flashback/default.nix
+++ b/pkgs/desktops/gnome-3/misc/gnome-flashback/default.nix
@@ -23,12 +23,14 @@
 , writeShellScriptBin
 , xkeyboard_config
 , runCommand
+, networkmanagerapplet
+, gnome-screensaver
 }:
 
 let
   pname = "gnome-flashback";
   version = "3.34.2";
-  requiredComponents = wmName: "RequiredComponents=${wmName};gnome-flashback;gnome-panel;org.gnome.SettingsDaemon.A11ySettings;org.gnome.SettingsDaemon.Color;org.gnome.SettingsDaemon.Datetime;org.gnome.SettingsDaemon.Housekeeping;org.gnome.SettingsDaemon.Keyboard;org.gnome.SettingsDaemon.MediaKeys;org.gnome.SettingsDaemon.Power;org.gnome.SettingsDaemon.PrintNotifications;org.gnome.SettingsDaemon.Rfkill;org.gnome.SettingsDaemon.ScreensaverProxy;org.gnome.SettingsDaemon.Sharing;org.gnome.SettingsDaemon.Smartcard;org.gnome.SettingsDaemon.Sound;org.gnome.SettingsDaemon.Wacom;org.gnome.SettingsDaemon.XSettings;";
+  requiredComponents = wmName: withScreenSaverProxy: "RequiredComponents=${wmName};gnome-flashback;gnome-panel;org.gnome.SettingsDaemon.A11ySettings;org.gnome.SettingsDaemon.Color;org.gnome.SettingsDaemon.Datetime;org.gnome.SettingsDaemon.Housekeeping;org.gnome.SettingsDaemon.Keyboard;org.gnome.SettingsDaemon.MediaKeys;org.gnome.SettingsDaemon.Power;org.gnome.SettingsDaemon.PrintNotifications;org.gnome.SettingsDaemon.Rfkill${stdenv.lib.optionalString withScreenSaverProxy ";org.gnome.SettingsDaemon.ScreensaverProxy"};org.gnome.SettingsDaemon.Sharing;org.gnome.SettingsDaemon.Smartcard;org.gnome.SettingsDaemon.Sound;org.gnome.SettingsDaemon.Wacom;org.gnome.SettingsDaemon.XSettings;";
   gnome-flashback = stdenv.mkDerivation rec {
     name = "${pname}-${version}";
 
@@ -44,13 +46,21 @@ let
       @@ -4 +4 @@
       -Exec=gnome-flashback
       +Exec=$out/bin/gnome-flashback
+      +++ data/autostart/gnome-flashback-nm-applet.desktop.in
+      @@ -6 +6 @@ Icon=nm-device-wireless
+      -Exec=nm-applet
+      +Exec=${networkmanagerapplet}/bin/nm-applet
+      +++ data/autostart/gnome-flashback-screensaver.desktop.in
+      @@ -7 +7 @@ Icon=preferences-desktop-screensaver
+      -Exec=gnome-screensaver
+      +Exec=${gnome-screensaver}/bin/gnome-screensaver
       END_PATCH
     '';
 
     postInstall = ''
       # Check that our expected RequiredComponents match the stock session files, but then don't install them.
       # They can be installed using mkSessionForWm.
-      grep '${requiredComponents "metacity"}' $out/share/gnome-session/sessions/gnome-flashback-metacity.session || (echo "RequiredComponents have changed, please update gnome-flashback/default.nix."; false)
+      grep '${requiredComponents "metacity" true}' $out/share/gnome-session/sessions/gnome-flashback-metacity.session || (echo "RequiredComponents have changed, please update gnome-flashback/default.nix."; false)
 
       rm -r $out/share/gnome-session
       rm -r $out/share/xsessions
@@ -90,7 +100,7 @@ let
         attrPath = "gnome3.${pname}";
       };
 
-      mkSessionForWm = { wmName, wmLabel, wmCommand }:
+      mkSessionForWm = { wmName, wmLabel, wmCommand, withScreenSaverProxy }:
         let
           wmApplication = writeTextFile {
             name = "gnome-flashback-${wmName}-wm";
@@ -115,7 +125,7 @@ let
           text = ''
             [GNOME Session]
             Name=GNOME Flashback (${wmLabel})
-            ${requiredComponents wmName}
+            ${requiredComponents wmName withScreenSaverProxy}
           '';
         };
 
diff --git a/pkgs/desktops/gnome-3/misc/gnome-screensaver/gnome-xscreensaver/default.nix b/pkgs/desktops/gnome-3/misc/gnome-screensaver/gnome-xscreensaver/default.nix
new file mode 100644
index 000000000000..2b14593a5fb3
--- /dev/null
+++ b/pkgs/desktops/gnome-3/misc/gnome-screensaver/gnome-xscreensaver/default.nix
@@ -0,0 +1,41 @@
+{ buildPythonPackage, dbus-python, pygobject3, xscreensaver }:
+
+buildPythonPackage {
+  pname = "gnome-xscreensaver";
+  version = "0.1";
+  src = ./.;
+
+  postPatch = ''
+    substituteInPlace gnomexscreensaver.py --subst-var-by XSCREENSAVER_BIN ${xscreensaver}/bin/
+  '';
+
+  postInstall = ''
+    mkdir -p $out/share/dbus-1/services
+    cat > $out/share/dbus-1/services/org.gnome.ScreenSaver.service <<END_DESKTOP
+    [D-BUS Service]
+    Name=org.gnome.ScreenSaver
+    Exec=$out/bin/gnome-screensaver
+    END_DESKTOP
+
+    cat > $out/share/dbus-1/services/org.freedesktop.ScreenSaver.service <<END_DESKTOP
+    [D-BUS Service]
+    Name=org.freedesktop.ScreenSaver
+    Exec=$out/bin/gnome-screensaver
+    END_DESKTOP
+
+    mkdir -p $out/etc/xdg/autostart
+    cat > $out/etc/xdg/autostart/gnome-screensaver <<END_DESKTOP
+    [Desktop Entry]
+    Type=Application
+    Name=Screensaver
+    Icon=preferences-desktop-screensaver
+    Exec=$out/bin/gnome-screensaver
+    OnlyShowIn=GNOME-Flashback;
+    NoDisplay=true
+    X-GNOME-Autostart-Phase=Application
+    X-GNOME-Autostart-Notify=true
+    END_DESKTOP
+  '';
+
+  propagatedBuildInputs = [ dbus-python pygobject3 ];
+}
\ No newline at end of file
diff --git a/pkgs/desktops/gnome-3/misc/gnome-screensaver/gnome-xscreensaver/gnomexscreensaver.py b/pkgs/desktops/gnome-3/misc/gnome-screensaver/gnome-xscreensaver/gnomexscreensaver.py
new file mode 100644
index 000000000000..828f5f6ea3c1
--- /dev/null
+++ b/pkgs/desktops/gnome-3/misc/gnome-screensaver/gnome-xscreensaver/gnomexscreensaver.py
@@ -0,0 +1,213 @@
+import subprocess
+from datetime import datetime
+import threading
+from time import sleep
+import os
+import dbus
+import dbus.service
+from dbus.mainloop.glib import DBusGMainLoop
+from gi.repository import GLib
+
+state_lock = threading.Lock()
+blank_time = None
+
+inhibition_lock = threading.Lock()
+inhibition_cookie = 0
+inhibitions = {}
+
+xscreensaver_bin = '@XSCREENSAVER_BIN@'
+
+def command_args(*args):
+  return [ xscreensaver_bin + "xscreensaver-command" ] + list(args)
+
+def command(*args):
+  print("command:", args)
+  subprocess.check_call(command_args(*args))
+
+def Lock():
+  command('-lock')
+
+def Cycle():
+  command('-cycle')
+
+def SimulateUserActivity():
+  command('-deactivate')
+
+def Inhibit(app_name, reason):
+  command('-deactivate')
+  with inhibition_lock:
+    cookie = inhibition_cookie
+    inhibition_cookie += 1
+    inhibitions[cookie] = ( app_name, reason )
+    return cookie
+
+def UnInhibit(cookie):
+  with inhibition_lock:
+    inhibitions.pop(cookie, None)
+
+def Throttle(app_name, reason, cookie):
+  # TODO, not sure if this is possible
+  pass
+
+def UnThrottle(cookie):
+  # TODO, not sure if this is possible
+  pass
+
+def SetActive(activate):
+  if activate:
+    command('-activate')
+  else:
+    command('-deactivate')
+
+def GetActive():
+  with state_lock:
+    return blank_time != None
+
+def GetActiveTime():
+  with state_lock:
+    if blank_time == None:
+      return 0
+    else:
+      time = datetime.now()
+      return int((time - blank_time).total_seconds())
+
+def GetSessionIdle():
+  # TODO: is this possible to implement?
+  return False
+
+def GetSessionIdleTime():
+  # TODO: is this possible to implement?
+  return 0
+
+class GnomeDbus(dbus.service.Object):
+  def __init__(self, bus):
+    bus_name = dbus.service.BusName('org.gnome.ScreenSaver', bus=bus)
+    dbus.service.Object.__init__(self, bus_name, '/org/gnome/ScreenSaver')
+
+  @dbus.service.method(dbus_interface='org.gnome.ScreenSaver', in_signature='', out_signature='')
+  def Lock(self):
+    Lock()
+
+  @dbus.service.method(dbus_interface='org.gnome.ScreenSaver', in_signature='', out_signature='')
+  def SimulateUserActivity(self):
+    SimulateUserActivity()
+
+  @dbus.service.method(dbus_interface='org.gnome.ScreenSaver', in_signature='', out_signature='b')
+  def GetActive(self):
+    return GetActive()
+
+  @dbus.service.method(dbus_interface='org.gnome.ScreenSaver', in_signature='', out_signature='u')
+  def GetActiveTime(self):
+    return GetActiveTime()
+
+  @dbus.service.method(dbus_interface='org.gnome.ScreenSaver', in_signature='b', out_signature='')
+  def SetActive(self, activate):
+    SetActive(activate)
+
+  @dbus.service.method(dbus_interface='org.gnome.ScreenSaver', in_signature='sss', out_signature='')
+  def ShowMessage(self, summary, body, icon):
+    pass
+
+  @dbus.service.signal(dbus_interface='org.gnome.ScreenSaver', signature='b')
+  def ActiveChanged(self, active):
+    pass
+
+class FreedesktopDbus(dbus.service.Object):
+  def __init__(self, bus):
+    bus_name = dbus.service.BusName('org.freedesktop.ScreenSaver', bus=bus)
+    dbus.service.Object.__init__(self, bus_name, '/org/freedesktop/ScreenSaver')
+
+  @dbus.service.method(dbus_interface='org.freedesktop.ScreenSaver', in_signature='', out_signature='')
+  def Lock(self):
+    Lock()
+
+  @dbus.service.method(dbus_interface='org.freedesktop.ScreenSaver', in_signature='', out_signature='')
+  def SimulateUserActivity(self):
+    SimulateUserActivity()
+
+  @dbus.service.method(dbus_interface='org.freedesktop.ScreenSaver', in_signature='', out_signature='b')
+  def GetActive(self):
+    return GetActive()
+
+  @dbus.service.method(dbus_interface='org.freedesktop.ScreenSaver', in_signature='', out_signature='u')
+  def GetActiveTime(self):
+    return GetActiveTime()
+
+  @dbus.service.method(dbus_interface='org.freedesktop.ScreenSaver', in_signature='b', out_signature='')
+  def SetActive(self, activate):
+    SetActive(activate)
+
+  @dbus.service.method(dbus_interface='org.freedesktop.ScreenSaver', in_signature='sss', out_signature='')
+  def ShowMessage(self, summary, body, icon):
+    pass
+
+  @dbus.service.signal(dbus_interface='org.freedesktop.ScreenSaver', signature='b')
+  def ActiveChanged(self, active):
+    pass
+
+  @dbus.service.method(dbus_interface='org.freedesktop.ScreenSaver', in_signature='', out_signature='u')
+  def GetSessionIdleTime(self):
+    return GetSessionIdleTime()
+
+  @dbus.service.method(dbus_interface='org.freedesktop.ScreenSaver', in_signature='ss', out_signature='u')
+  def Inhibit(self, app_name, reason):
+    return Inhibit(app_name, reason)
+
+  @dbus.service.method(dbus_interface='org.freedesktop.ScreenSaver', in_signature='u', out_signature='')
+  def UnInhibit(self, cookie):
+    UnInhibit(cookie)
+
+  @dbus.service.method(dbus_interface='org.freedesktop.ScreenSaver', in_signature='ss', out_signature='u')
+  def Throttle(self, app_name, reason):
+    return Throttle(app_name, reason)
+
+  @dbus.service.method(dbus_interface='org.freedesktop.ScreenSaver', in_signature='u', out_signature='')
+  def UnThrottle(self, cookie):
+    UnThrottle(cookie)
+
+dbus_loop = DBusGMainLoop()
+bus = dbus.SessionBus(mainloop=dbus_loop)
+gnome_dbus = GnomeDbus(bus)
+freedesktop_dbus = FreedesktopDbus(bus)
+
+def ActiveChanged(active):
+  gnome_dbus.ActiveChanged(active)
+  freedesktop_dbus.ActiveChanged(active)
+
+# If we have any inhibitions, repeatedly call -deactivate.
+# TODO: Is this possible without polling?
+def inhibitor():
+  while True:
+    with inhibition_lock:
+      if inhibitions:
+        command('-deactivate')
+
+    sleep(40) # The minimum sleep time in xscreensaver is 1 minute, so this should keep it deactivated safely.
+
+def watcher():
+  watch_proc = subprocess.Popen(command_args("-watch"), stdout=subprocess.PIPE, universal_newlines=True)
+  for line in watch_proc.stdout:
+    event = line.split(' ')[0]
+    if event == 'BLANK':
+      with state_lock:
+        blank_time = datetime.now()
+        ActiveChanged(True)
+    elif event == 'UNBLANK':
+      with state_lock:
+        blank_time = None
+        ActiveChanged(False)
+
+# def main():
+  # Create a process group so that our subprocesses get cleaned up.
+os.setpgrp()
+
+xscreensaver_proc = subprocess.Popen([ xscreensaver_bin + "xscreensaver", "-no-splash" ])
+
+inhibitor_thread = threading.Thread(None, inhibitor, daemon=True)
+inhibitor_thread.start()
+
+watcher_thread = threading.Thread(None, watcher, daemon=True)
+watcher_thread.start()
+
+loop = GLib.MainLoop()
+loop.run()
\ No newline at end of file
diff --git a/pkgs/desktops/gnome-3/misc/gnome-screensaver/gnome-xscreensaver/setup.py b/pkgs/desktops/gnome-3/misc/gnome-screensaver/gnome-xscreensaver/setup.py
new file mode 100644
index 000000000000..e20daa2795c7
--- /dev/null
+++ b/pkgs/desktops/gnome-3/misc/gnome-screensaver/gnome-xscreensaver/setup.py
@@ -0,0 +1,12 @@
+from setuptools import setup
+
+setup(
+  name='gnome-xscreensaver',
+  version='0.1.0',
+  py_modules=['gnomexscreensaver'],
+  install_requires=['pygobject'],
+  entry_points='''
+      [console_scripts]
+      gnome-screensaver=gnomexscreensaver:main
+  ''',
+)
\ No newline at end of file
