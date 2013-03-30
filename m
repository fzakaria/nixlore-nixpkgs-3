From: "ierton" <ierton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wicd - dhclient interaction is broken
Date: Sat, 30 Mar 2013 11:58:27 +0000
Message-ID: <424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424
X-GitHub-Login: ierton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, looks like it doesn't work as well as it did before the 0037e518b06ac491cc19b6fcbd6e143c28f2d5de
Looks like it tries to change dhclient's config, which is in nix store and thus, immutable. 

Here is wicd-gtk console output after pressing 'cancel' button on stalled connection:

```
(wicd-client.py:3525): gtk-xfce-engine-CRITICAL **: draw_box: assertion `height >= -1' failed
Traceback (most recent call last):
  File "/nix/store/1cqdqldjr66277i4lih0bmk4mj8h780w-wicd-1.7.2.4/share/gtk/gui.py", line 376, in cancel_connect
    daemon.CancelConnect()
  File "/nix/store/c44jmaqi6qydl8dakhbiq60qr8pifw1w-dbus-python-1.1.1/lib/python2.7/site-packages/dbus/proxies.py", line 145, in __call__
    **keywords)
  File "/nix/store/c44jmaqi6qydl8dakhbiq60qr8pifw1w-dbus-python-1.1.1/lib/python2.7/site-packages/dbus/connection.py", line 651, in call_blocking
    message, timeout)
dbus.exceptions.DBusException: org.freedesktop.DBus.Python.IOError: Traceback (most recent call last):
  File "/nix/store/c44jmaqi6qydl8dakhbiq60qr8pifw1w-dbus-python-1.1.1/lib/python2.7/site-packages/dbus/service.py", line 707, in _message_cb
    retval = candidate_method(self, *args, **keywords)
  File "/nix/store/1cqdqldjr66277i4lih0bmk4mj8h780w-wicd-1.7.2.4/share/daemon/wicd-daemon.py", line 407, in CancelConnect
    self.wifi.ReleaseDHCP()
  File "/nix/store/1cqdqldjr66277i4lih0bmk4mj8h780w-wicd-1.7.2.4/lib/python2.7/site-packages/wicd/networking.py", line 238, in ReleaseDHCP
    return self.iface.ReleaseDHCP()
  File "/nix/store/1cqdqldjr66277i4lih0bmk4mj8h780w-wicd-1.7.2.4/lib/python2.7/site-packages/wicd/wnettools.py", line 195, in newfunc
    return func(self, *args, **kwargs)
  File "/nix/store/1cqdqldjr66277i4lih0bmk4mj8h780w-wicd-1.7.2.4/lib/python2.7/site-packages/wicd/wnettools.py", line 628, in ReleaseDHCP
    cmd = self._get_dhcp_command("release")
  File "/nix/store/1cqdqldjr66277i4lih0bmk4mj8h780w-wicd-1.7.2.4/lib/python2.7/site-packages/wicd/wnettools.py", line 323, in _get_dhcp_command
    output_conf = open(dhclient_conf_path, 'w')
IOError: [Errno 30] Read-only file system: '/nix/store/1cqdqldjr66277i4lih0bmk4mj8h780w-wicd-1.7.2.4/var/lib/dhclient.conf'
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/424
