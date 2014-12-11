From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-tweak-tool does not work in XFCE
Date: Thu, 11 Dec 2014 15:42:10 +0000
Message-ID: <5298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5298
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't start up. Instead, it returns the following error:
``` python
$ gnome-tweak-tool 

** (.gnome-tweak-tool-wrapped:8504): WARNING **: Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files
WARNING : Shell not installed or running
GLib-GIO-Message: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
WARNING : Error loading desktopfile: /home/wizeman/.config/autostart/gnome-keyring-gpg.desktop
INFO    : GSetting missing org.gnome.mutter
Traceback (most recent call last):
  File "/nix/store/7cm1j9wznpzxvd7i89whkaz8xkhimav5-gnome-tweak-tool-3.12.0/lib/python2.7/site-packages/gtweak/app.py", line 39, in do_activate
    self.win = Window(self, model)
  File "/nix/store/7cm1j9wznpzxvd7i89whkaz8xkhimav5-gnome-tweak-tool-3.12.0/lib/python2.7/site-packages/gtweak/tweakview.py", line 54, in __init__
    self._model.load_tweaks(self)
  File "/nix/store/7cm1j9wznpzxvd7i89whkaz8xkhimav5-gnome-tweak-tool-3.12.0/lib/python2.7/site-packages/gtweak/tweakmodel.py", line 125, in load_tweaks
    mods = __import__("gtweak.tweaks", globals(), locals(), tweak_files, 0)
  File "/nix/store/7cm1j9wznpzxvd7i89whkaz8xkhimav5-gnome-tweak-tool-3.12.0/lib/python2.7/site-packages/gtweak/tweaks/tweak_group_shell.py", line 65, in <module>
    sw = StaticWorkspaceTweak(size_group=sg, loaded=_shell_loaded)
  File "/nix/store/7cm1j9wznpzxvd7i89whkaz8xkhimav5-gnome-tweak-tool-3.12.0/lib/python2.7/site-packages/gtweak/tweaks/tweak_group_shell.py", line 49, in __init__
    default = self.STATUS.keys()[self.STATUS.values().index(self.settings[self.key_name])]
ValueError: None is not in list
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5298
