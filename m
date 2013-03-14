From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wicd failure
Date: Thu, 14 Mar 2013 00:57:04 +0000
Message-ID: <379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As reported by @cpages on the mailing list, wicd is currently broken. wicd-daemon.py and other wicd tools fail to import gobject. This was caused by a recent update to pygobject in which the python code for gobject has moved to a different location (I pushed that change >_>). I will push a fix for that to a branch shortly, but wicd then fails with another error which causes my wireless interface to stop working. The wicd client reports that it authenticates and associates with an access point correctly, but fails after that. 

The error I get is as follows, although this looks more like a symptom of another error:

```
ERROR:dbus.connection:Exception in handler for D-Bus signal:
Traceback (most recent call last):
  File "/nix/store/zk8666hkj4gr8vqr851bw3xdbs6bsjvm-dbus-python-0.84.0/lib/python2.7/site-packages/dbus/connection.py", line 214, in maybe_handle_message
    self._handler(*args, **kwargs)
  File "/nix/store/pri7in6jwhlhxrkiwf96gjzx9dh1y2af-wicd-1.7.1-beta2/share/gtk/gui.py", line 242, in handle_connection_results
    error(self.window, language[results], block=False)
KeyError: dbus.String(u'Failed') 
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/379
