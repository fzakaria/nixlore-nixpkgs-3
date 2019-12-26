From: "Patrick Chilton" <chpatrick@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tweaks
Date: Thu, 26 Dec 2019 15:59:42 +0000
Message-ID: <76540.patch.7d99da93b038@nixpkgs.nixlore.dev>
In-Reply-To: <76540@nixpkgs.nixlore.dev>
References: <76540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76540/commits/7d99da93b038607d40701fa920301502a5fbd76e
X-GitHub-Login: chpatrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnome-xscreensaver/default.nix            |  10 +-
 .../gnome-xscreensaver/gnomexscreensaver.py   | 297 ++++++++++--------
 .../gnome-xscreensaver/setup.py               |   2 +-
 3 files changed, 171 insertions(+), 138 deletions(-)

diff --git a/pkgs/desktops/gnome-3/misc/gnome-screensaver/gnome-xscreensaver/default.nix b/pkgs/desktops/gnome-3/misc/gnome-screensaver/gnome-xscreensaver/default.nix
index 2b14593a5fb3..a67ff53ef646 100644
--- a/pkgs/desktops/gnome-3/misc/gnome-screensaver/gnome-xscreensaver/default.nix
+++ b/pkgs/desktops/gnome-3/misc/gnome-screensaver/gnome-xscreensaver/default.nix
@@ -1,4 +1,4 @@
-{ buildPythonPackage, dbus-python, pygobject3, xscreensaver }:
+{ buildPythonPackage, dbus-python, pygobject3, python-prctl, xscreensaver, xprintidle-ng }:
 
 buildPythonPackage {
   pname = "gnome-xscreensaver";
@@ -6,9 +6,13 @@ buildPythonPackage {
   src = ./.;
 
   postPatch = ''
-    substituteInPlace gnomexscreensaver.py --subst-var-by XSCREENSAVER_BIN ${xscreensaver}/bin/
+    substituteInPlace gnomexscreensaver.py \
+      --subst-var-by XSCREENSAVER_BIN ${xscreensaver}/bin/ \
+      --subst-var-by XPRINTIDLE_BIN ${xprintidle-ng}/bin/
   '';
 
+  propagatedBuildInputs = [ dbus-python pygobject3 python-prctl ];
+
   postInstall = ''
     mkdir -p $out/share/dbus-1/services
     cat > $out/share/dbus-1/services/org.gnome.ScreenSaver.service <<END_DESKTOP
@@ -36,6 +40,4 @@ buildPythonPackage {
     X-GNOME-Autostart-Notify=true
     END_DESKTOP
   '';
-
-  propagatedBuildInputs = [ dbus-python pygobject3 ];
 }
\ No newline at end of file
diff --git a/pkgs/desktops/gnome-3/misc/gnome-screensaver/gnome-xscreensaver/gnomexscreensaver.py b/pkgs/desktops/gnome-3/misc/gnome-screensaver/gnome-xscreensaver/gnomexscreensaver.py
index 828f5f6ea3c1..67e3bfd44ded 100644
--- a/pkgs/desktops/gnome-3/misc/gnome-screensaver/gnome-xscreensaver/gnomexscreensaver.py
+++ b/pkgs/desktops/gnome-3/misc/gnome-screensaver/gnome-xscreensaver/gnomexscreensaver.py
@@ -7,6 +7,8 @@ import dbus
 import dbus.service
 from dbus.mainloop.glib import DBusGMainLoop
 from gi.repository import GLib
+import prctl
+import signal
 
 state_lock = threading.Lock()
 blank_time = None
@@ -16,154 +18,172 @@ inhibition_cookie = 0
 inhibitions = {}
 
 xscreensaver_bin = '@XSCREENSAVER_BIN@'
+if xscreensaver_bin == '@' + 'XSCREENSAVER_BIN' + '@':
+    xscreensaver_bin = ''
+
+xprintidle_bin = '@XPRINTIDLE_BIN@'
+if xprintidle_bin == '@' + 'XPRINTIDLE_BIN' + '@':
+    xprintidle_bin = ''
+
 
 def command_args(*args):
-  return [ xscreensaver_bin + "xscreensaver-command" ] + list(args)
+    return [ xscreensaver_bin + "xscreensaver-command" ] + list(args)
 
 def command(*args):
-  print("command:", args)
-  subprocess.check_call(command_args(*args))
+    subprocess.check_call(command_args(*args), preexec_fn=set_deathsig())
+
+# make child processes get killed if this process exits
+def set_deathsig():
+    prctl.set_pdeathsig(signal.SIGTERM)
+
+def get_idle_seconds():
+    idle_ms = subprocess.check_output([xprintidle_bin + "xprintidle-ng"], universal_newlines=True, preexec_fn=set_deathsig())
+    return float(idle_ms) / 1000.0
 
 def Lock():
-  command('-lock')
+    command('-lock')
 
 def Cycle():
-  command('-cycle')
+    command('-cycle')
 
 def SimulateUserActivity():
-  command('-deactivate')
+    command('-deactivate')
 
 def Inhibit(app_name, reason):
-  command('-deactivate')
-  with inhibition_lock:
-    cookie = inhibition_cookie
-    inhibition_cookie += 1
-    inhibitions[cookie] = ( app_name, reason )
-    return cookie
+    command('-deactivate')
+    with inhibition_lock:
+        cookie = inhibition_cookie
+        inhibition_cookie += 1
+        inhibitions[cookie] = ( app_name, reason )
+        return cookie
 
 def UnInhibit(cookie):
-  with inhibition_lock:
-    inhibitions.pop(cookie, None)
+    with inhibition_lock:
+        inhibitions.pop(cookie, None)
 
 def Throttle(app_name, reason, cookie):
-  # TODO, not sure if this is possible
-  pass
+    # TODO, not sure if this is possible
+    pass
 
 def UnThrottle(cookie):
-  # TODO, not sure if this is possible
-  pass
+    # TODO, not sure if this is possible
+    pass
 
 def SetActive(activate):
-  if activate:
-    command('-activate')
-  else:
-    command('-deactivate')
+    if activate:
+        command('-activate')
+    else:
+        command('-deactivate')
 
 def GetActive():
-  with state_lock:
-    return blank_time != None
+    with state_lock:
+        return blank_time != None
 
 def GetActiveTime():
-  with state_lock:
-    if blank_time == None:
-      return 0
-    else:
-      time = datetime.now()
-      return int((time - blank_time).total_seconds())
+    with state_lock:
+        if blank_time == None:
+            return 0
+        else:
+            time = datetime.now()
+            return int((time - blank_time).total_seconds())
+
+idle_threshold_seconds = 5 # picked arbitrarily
 
 def GetSessionIdle():
-  # TODO: is this possible to implement?
-  return False
+    return get_idle_seconds() > idle_threshold_seconds
 
 def GetSessionIdleTime():
-  # TODO: is this possible to implement?
-  return 0
+    return int(max(get_idle_seconds() - idle_threshold_seconds, 0))
 
 class GnomeDbus(dbus.service.Object):
-  def __init__(self, bus):
-    bus_name = dbus.service.BusName('org.gnome.ScreenSaver', bus=bus)
-    dbus.service.Object.__init__(self, bus_name, '/org/gnome/ScreenSaver')
+    def __init__(self, bus):
+        bus_name = dbus.service.BusName('org.gnome.ScreenSaver', bus=bus)
+        dbus.service.Object.__init__(self, bus_name, '/org/gnome/ScreenSaver')
 
-  @dbus.service.method(dbus_interface='org.gnome.ScreenSaver', in_signature='', out_signature='')
-  def Lock(self):
-    Lock()
+    @dbus.service.method(dbus_interface='org.gnome.ScreenSaver', in_signature='', out_signature='')
+    def Lock(self):
+        Lock()
 
-  @dbus.service.method(dbus_interface='org.gnome.ScreenSaver', in_signature='', out_signature='')
-  def SimulateUserActivity(self):
-    SimulateUserActivity()
+    @dbus.service.method(dbus_interface='org.gnome.ScreenSaver', in_signature='', out_signature='')
+    def SimulateUserActivity(self):
+        SimulateUserActivity()
 
-  @dbus.service.method(dbus_interface='org.gnome.ScreenSaver', in_signature='', out_signature='b')
-  def GetActive(self):
-    return GetActive()
+    @dbus.service.method(dbus_interface='org.gnome.ScreenSaver', in_signature='', out_signature='b')
+    def GetActive(self):
+        return GetActive()
 
-  @dbus.service.method(dbus_interface='org.gnome.ScreenSaver', in_signature='', out_signature='u')
-  def GetActiveTime(self):
-    return GetActiveTime()
+    @dbus.service.method(dbus_interface='org.gnome.ScreenSaver', in_signature='', out_signature='u')
+    def GetActiveTime(self):
+        return GetActiveTime()
 
-  @dbus.service.method(dbus_interface='org.gnome.ScreenSaver', in_signature='b', out_signature='')
-  def SetActive(self, activate):
-    SetActive(activate)
+    @dbus.service.method(dbus_interface='org.gnome.ScreenSaver', in_signature='b', out_signature='')
+    def SetActive(self, activate):
+        SetActive(activate)
 
-  @dbus.service.method(dbus_interface='org.gnome.ScreenSaver', in_signature='sss', out_signature='')
-  def ShowMessage(self, summary, body, icon):
-    pass
+    @dbus.service.method(dbus_interface='org.gnome.ScreenSaver', in_signature='sss', out_signature='')
+    def ShowMessage(self, summary, body, icon):
+        pass
 
-  @dbus.service.signal(dbus_interface='org.gnome.ScreenSaver', signature='b')
-  def ActiveChanged(self, active):
-    pass
+    @dbus.service.signal(dbus_interface='org.gnome.ScreenSaver', signature='b')
+    def ActiveChanged(self, active):
+        pass
 
 class FreedesktopDbus(dbus.service.Object):
-  def __init__(self, bus):
-    bus_name = dbus.service.BusName('org.freedesktop.ScreenSaver', bus=bus)
-    dbus.service.Object.__init__(self, bus_name, '/org/freedesktop/ScreenSaver')
+    def __init__(self, bus):
+        bus_name = dbus.service.BusName('org.freedesktop.ScreenSaver', bus=bus)
+        dbus.service.Object.__init__(self, bus_name, '/org/freedesktop/ScreenSaver')
 
-  @dbus.service.method(dbus_interface='org.freedesktop.ScreenSaver', in_signature='', out_signature='')
-  def Lock(self):
-    Lock()
+    @dbus.service.method(dbus_interface='org.freedesktop.ScreenSaver', in_signature='', out_signature='')
+    def Lock(self):
+        Lock()
 
-  @dbus.service.method(dbus_interface='org.freedesktop.ScreenSaver', in_signature='', out_signature='')
-  def SimulateUserActivity(self):
-    SimulateUserActivity()
+    @dbus.service.method(dbus_interface='org.freedesktop.ScreenSaver', in_signature='', out_signature='')
+    def SimulateUserActivity(self):
+        SimulateUserActivity()
 
-  @dbus.service.method(dbus_interface='org.freedesktop.ScreenSaver', in_signature='', out_signature='b')
-  def GetActive(self):
-    return GetActive()
+    @dbus.service.method(dbus_interface='org.freedesktop.ScreenSaver', in_signature='', out_signature='b')
+    def GetActive(self):
+        return GetActive()
 
-  @dbus.service.method(dbus_interface='org.freedesktop.ScreenSaver', in_signature='', out_signature='u')
-  def GetActiveTime(self):
-    return GetActiveTime()
+    @dbus.service.method(dbus_interface='org.freedesktop.ScreenSaver', in_signature='', out_signature='u')
+    def GetActiveTime(self):
+        return GetActiveTime()
 
-  @dbus.service.method(dbus_interface='org.freedesktop.ScreenSaver', in_signature='b', out_signature='')
-  def SetActive(self, activate):
-    SetActive(activate)
+    @dbus.service.method(dbus_interface='org.freedesktop.ScreenSaver', in_signature='b', out_signature='')
+    def SetActive(self, activate):
+        SetActive(activate)
 
-  @dbus.service.method(dbus_interface='org.freedesktop.ScreenSaver', in_signature='sss', out_signature='')
-  def ShowMessage(self, summary, body, icon):
-    pass
+    @dbus.service.method(dbus_interface='org.freedesktop.ScreenSaver', in_signature='sss', out_signature='')
+    def ShowMessage(self, summary, body, icon):
+        pass
 
-  @dbus.service.signal(dbus_interface='org.freedesktop.ScreenSaver', signature='b')
-  def ActiveChanged(self, active):
-    pass
+    @dbus.service.signal(dbus_interface='org.freedesktop.ScreenSaver', signature='b')
+    def ActiveChanged(self, active):
+        pass
 
-  @dbus.service.method(dbus_interface='org.freedesktop.ScreenSaver', in_signature='', out_signature='u')
-  def GetSessionIdleTime(self):
-    return GetSessionIdleTime()
+    @dbus.service.method(dbus_interface='org.freedesktop.ScreenSaver', in_signature='', out_signature='b')
+    def GetSessionIdle(self):
+        return GetSessionIdle()
 
-  @dbus.service.method(dbus_interface='org.freedesktop.ScreenSaver', in_signature='ss', out_signature='u')
-  def Inhibit(self, app_name, reason):
-    return Inhibit(app_name, reason)
+    @dbus.service.method(dbus_interface='org.freedesktop.ScreenSaver', in_signature='', out_signature='u')
+    def GetSessionIdleTime(self):
+        return GetSessionIdleTime()
 
-  @dbus.service.method(dbus_interface='org.freedesktop.ScreenSaver', in_signature='u', out_signature='')
-  def UnInhibit(self, cookie):
-    UnInhibit(cookie)
+    @dbus.service.method(dbus_interface='org.freedesktop.ScreenSaver', in_signature='ss', out_signature='u')
+    def Inhibit(self, app_name, reason):
+        return Inhibit(app_name, reason)
 
-  @dbus.service.method(dbus_interface='org.freedesktop.ScreenSaver', in_signature='ss', out_signature='u')
-  def Throttle(self, app_name, reason):
-    return Throttle(app_name, reason)
+    @dbus.service.method(dbus_interface='org.freedesktop.ScreenSaver', in_signature='u', out_signature='')
+    def UnInhibit(self, cookie):
+        UnInhibit(cookie)
 
-  @dbus.service.method(dbus_interface='org.freedesktop.ScreenSaver', in_signature='u', out_signature='')
-  def UnThrottle(self, cookie):
-    UnThrottle(cookie)
+    @dbus.service.method(dbus_interface='org.freedesktop.ScreenSaver', in_signature='ss', out_signature='u')
+    def Throttle(self, app_name, reason):
+        return Throttle(app_name, reason)
+
+    @dbus.service.method(dbus_interface='org.freedesktop.ScreenSaver', in_signature='u', out_signature='')
+    def UnThrottle(self, cookie):
+        UnThrottle(cookie)
 
 dbus_loop = DBusGMainLoop()
 bus = dbus.SessionBus(mainloop=dbus_loop)
@@ -171,43 +191,54 @@ gnome_dbus = GnomeDbus(bus)
 freedesktop_dbus = FreedesktopDbus(bus)
 
 def ActiveChanged(active):
-  gnome_dbus.ActiveChanged(active)
-  freedesktop_dbus.ActiveChanged(active)
+    gnome_dbus.ActiveChanged(active)
+    freedesktop_dbus.ActiveChanged(active)
 
 # If we have any inhibitions, repeatedly call -deactivate.
 # TODO: Is this possible without polling?
 def inhibitor():
-  while True:
-    with inhibition_lock:
-      if inhibitions:
-        command('-deactivate')
-
-    sleep(40) # The minimum sleep time in xscreensaver is 1 minute, so this should keep it deactivated safely.
-
-def watcher():
-  watch_proc = subprocess.Popen(command_args("-watch"), stdout=subprocess.PIPE, universal_newlines=True)
-  for line in watch_proc.stdout:
-    event = line.split(' ')[0]
-    if event == 'BLANK':
-      with state_lock:
-        blank_time = datetime.now()
-        ActiveChanged(True)
-    elif event == 'UNBLANK':
-      with state_lock:
-        blank_time = None
-        ActiveChanged(False)
-
-# def main():
-  # Create a process group so that our subprocesses get cleaned up.
-os.setpgrp()
-
-xscreensaver_proc = subprocess.Popen([ xscreensaver_bin + "xscreensaver", "-no-splash" ])
-
-inhibitor_thread = threading.Thread(None, inhibitor, daemon=True)
-inhibitor_thread.start()
-
-watcher_thread = threading.Thread(None, watcher, daemon=True)
-watcher_thread.start()
-
-loop = GLib.MainLoop()
-loop.run()
\ No newline at end of file
+    while True:
+        with inhibition_lock:
+            if inhibitions:
+                command('-deactivate')
+
+        sleep(40) # The minimum sleep time in xscreensaver is 1 minute, so this should keep it deactivated safely.
+
+def check_started(process):
+    try:
+        # Wait a bit to see if the process exits immediately.
+        return_code = process.wait(0.5)
+        raise RuntimeError("%s exited with code %d" % ( ' '.join(process.args), return_code ))
+    except subprocess.TimeoutExpired:
+        return
+
+def watcher(watch_proc):
+    for line in watch_proc.stdout:
+        event = line.split(' ')[0]
+        if event == 'BLANK':
+            with state_lock:
+                blank_time = datetime.now()
+                ActiveChanged(True)
+        elif event == 'UNBLANK':
+            with state_lock:
+                blank_time = None
+                ActiveChanged(False)
+
+def main():
+    xscreensaver_proc = subprocess.Popen([ xscreensaver_bin + "xscreensaver", "-no-splash" ], preexec_fn=set_deathsig())
+    check_started(xscreensaver_proc)
+
+    watch_proc = subprocess.Popen(command_args("-watch"), stdout=subprocess.PIPE, universal_newlines=True, preexec_fn=set_deathsig())
+    check_started(watch_proc)
+
+    watcher_thread = threading.Thread(None, watcher, args=[ watch_proc ], daemon=True)
+    watcher_thread.start()
+
+    inhibitor_thread = threading.Thread(None, inhibitor, daemon=True)
+    inhibitor_thread.start()
+
+    loop = GLib.MainLoop()
+    loop.run()
+
+if __name__ == '__main__':
+    main()
\ No newline at end of file
diff --git a/pkgs/desktops/gnome-3/misc/gnome-screensaver/gnome-xscreensaver/setup.py b/pkgs/desktops/gnome-3/misc/gnome-screensaver/gnome-xscreensaver/setup.py
index e20daa2795c7..fa72810cc2eb 100644
--- a/pkgs/desktops/gnome-3/misc/gnome-screensaver/gnome-xscreensaver/setup.py
+++ b/pkgs/desktops/gnome-3/misc/gnome-screensaver/gnome-xscreensaver/setup.py
@@ -4,7 +4,7 @@ setup(
   name='gnome-xscreensaver',
   version='0.1.0',
   py_modules=['gnomexscreensaver'],
-  install_requires=['pygobject'],
+  install_requires=['pygobject', 'python-prctl'],
   entry_points='''
       [console_scripts]
       gnome-screensaver=gnomexscreensaver:main
