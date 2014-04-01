From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virt-manager: update to 1.0.1, fix&update dependencies, gtk3 support
Date: Tue, 01 Apr 2014 19:26:24 +0000
Message-ID: <2015.c39247659@nixpkgs.nixlore.dev>
In-Reply-To: <2015@nixpkgs.nixlore.dev>
References: <2015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2015#issuecomment-39247659
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `virt-manager --debug` shows a traceback for the "could not get a reference to type class" error:

```
** (.virt-manager-wrapped:10757): WARNING **: Failed to load shared library 'libspice-client-glib-2.0.so.8' referenced by the typelib: libspice-client-glib-2.0.so.8: cannot open shared object file: No such file or directory
/nix/store/rzgs4zmyaf6k1x9i0q7kp8zh58k4ckcq-python2.7-virt-manager-1.0.1/share/virt-manager/virtManager/console.py:728: Warning: cannot retrieve class for invalid (unclassed) type 'void'
  self.spice_session = SpiceClientGLib.Session()
[Tue, 01 Apr 2014 21:22:57 virt-manager 10757] ERROR (console:1509) Error connection to graphical console
Traceback (most recent call last):
  File "/nix/store/rzgs4zmyaf6k1x9i0q7kp8zh58k4ckcq-python2.7-virt-manager-1.0.1/share/virt-manager/virtManager/console.py", line 1507, in _try_login
    self.viewer.open_ginfo(ginfo)
  File "/nix/store/rzgs4zmyaf6k1x9i0q7kp8zh58k4ckcq-python2.7-virt-manager-1.0.1/share/virt-manager/virtManager/console.py", line 352, in open_ginfo
    self.open_host(ginfo)
  File "/nix/store/rzgs4zmyaf6k1x9i0q7kp8zh58k4ckcq-python2.7-virt-manager-1.0.1/share/virt-manager/virtManager/console.py", line 749, in open_host
    self._create_spice_session()
  File "/nix/store/rzgs4zmyaf6k1x9i0q7kp8zh58k4ckcq-python2.7-virt-manager-1.0.1/share/virt-manager/virtManager/console.py", line 728, in _create_spice_session
    self.spice_session = SpiceClientGLib.Session()
TypeError: could not get a reference to type class
```

And for the VNC error:

```
[Tue, 01 Apr 2014 21:25:19 virt-manager 10757] DEBUG (console:1494) Starting connect process for proto=vnc trans=None connhost=127.0.0.1 connuser=None connport=None gaddr=127.0.0.1 gport=5900 gtlsport=None gsocket=None

** (.virt-manager-wrapped:10757): WARNING **: Failed to load shared library 'libgvnc-1.0.so.0' referenced by the typelib: libgvnc-1.0.so.0: cannot open shared object file: No such file or directory

** (.virt-manager-wrapped:10757): WARNING **: Failed to load shared library 'libgtk-vnc-2.0.so.0' referenced by the typelib: libgtk-vnc-2.0.so.0: cannot open shared object file: No such file or directory
[Tue, 01 Apr 2014 21:25:19 virt-manager 10757] ERROR (console:1509) Error connection to graphical console
Traceback (most recent call last):
  File "/nix/store/rzgs4zmyaf6k1x9i0q7kp8zh58k4ckcq-python2.7-virt-manager-1.0.1/share/virt-manager/virtManager/console.py", line 1497, in _try_login
    self.viewer = VNCViewer(self)
  File "/nix/store/rzgs4zmyaf6k1x9i0q7kp8zh58k4ckcq-python2.7-virt-manager-1.0.1/share/virt-manager/virtManager/console.py", line 390, in __init__
    self.display = GtkVnc.Display.new()
GError: Could not locate vnc_display_new: (null)
```
