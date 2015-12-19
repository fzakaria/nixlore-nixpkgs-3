From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: IBus input methods having no effect in GTK2
Date: Sat, 19 Dec 2015 11:41:39 +0000
Message-ID: <11558.c165978272@nixpkgs.nixlore.dev>
In-Reply-To: <11558@nixpkgs.nixlore.dev>
References: <11558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11558#issuecomment-165978272
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to mfabian of ibus, I narrowed it down to being a GTK2 problem. IBus does work for me in xterm and gedit, but still not Firefox and Terminator. Starting Terminator _from Terminator_ gives a relevant error message, then crashes:
```
$ terminator

** (process:27918): WARNING **: Trying to register gtype 'GMountMountFlags' as enum when in fact it is of type 'GFlags'

** (process:27918): WARNING **: Trying to register gtype 'GDriveStartFlags' as enum when in fact it is of type 'GFlags'

** (process:27918): WARNING **: Trying to register gtype 'GSocketMsgFlags' as enum when in fact it is of type 'GFlags'
/nix/store/xwxjqxrli9g0qk95rxiy1abn302b55w0-terminator-0.97/lib/python2.7/site-packages/terminatorlib/window.py:63: Warning: The property GtkWindow:allow-shrink is deprecated and shouldn't be used anymore. It will be removed in a future version.
  self.set_property('allow-shrink', True)

** (.terminator-wrapped:27918): WARNING **: Binding '<Shift><Control><Alt>a' failed!
Unable to bind hide_window key, another instance/window has it.
/nix/store/xwxjqxrli9g0qk95rxiy1abn302b55w0-terminator-0.97/lib/python2.7/site-packages/terminatorlib/window.py:384: GtkWarning: GModule (/nix/store/sz7dbblgaq7svw1qzs3z89bybbizrclb-gtk-exe-env/lib/gtk-2.0/2.10.0/immodules/im-ibus.so) initialization check failed: GLib version too old (micro mismatch)
  self.present()
/nix/store/xwxjqxrli9g0qk95rxiy1abn302b55w0-terminator-0.97/lib/python2.7/site-packages/terminatorlib/window.py:384: GtkWarning: Loading IM context type 'ibus' failed
  self.present()
/nix/store/xwxjqxrli9g0qk95rxiy1abn302b55w0-terminator-0.97/bin/.terminator-wrapped:118: GtkWarning: GModule (/nix/store/sz7dbblgaq7svw1qzs3z89bybbizrclb-gtk-exe-env/lib/gtk-2.0/2.10.0/immodules/im-ibus.so) initialization check failed: GLib version too old (micro mismatch)
  gtk.main()
/nix/store/xwxjqxrli9g0qk95rxiy1abn302b55w0-terminator-0.97/bin/.terminator-wrapped:118: GtkWarning: Loading IM context type 'ibus' failed
  gtk.main()
```
