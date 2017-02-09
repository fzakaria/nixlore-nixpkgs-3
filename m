From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tomboy: init at 1.15.7
Date: Thu, 09 Feb 2017 14:18:56 +0000
Message-ID: <22589.c278653651@nixpkgs.nixlore.dev>
In-Reply-To: <22589@nixpkgs.nixlore.dev>
References: <22589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22589#issuecomment-278653651
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fails for me in a nix-shell:
```
$ tomboy 

Unhandled Exception:
GLib.GException: Failed to contact configuration server; the most common cause is a missing or misconfigured D-Bus session bus daemon. See http://projects.gnome.org/gconf/ for information. (Details -  1: GetIOR failed: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.gnome.GConf was not provided by any .service files)
  at GConf.Client.GetConnections (System.String dir) [0x00000] in <filename unknown>:0 
  at GConf.Client.AddNotify (System.String dir, GConf.NotifyEventHandler notify) [0x00000] in <filename unknown>:0 
  at Tomboy.GConfPreferencesClient.AddNotify (System.String dir, Tomboy.NotifyEventHandler notify) [0x00000] in <filename unknown>:0 
  at Tomboy.Preferences.get_Client () [0x00000] in <filename unknown>:0 
  at Tomboy.Preferences.Get (System.String key) [0x00000] in <filename unknown>:0 
  at Tomboy.TomboyTray.MakeTrayNotesMenu () [0x00000] in <filename unknown>:0 
  at Tomboy.TomboyTray..ctor (Tomboy.NoteManager manager) [0x00000] in <filename unknown>:0 
  at Tomboy.TomboyTray..ctor (Tomboy.NoteManager manager, ITomboyTray tray) [0x00000] in <filename unknown>:0 
  at Tomboy.TomboyTrayIcon..ctor (Tomboy.NoteManager manager) [0x00000] in <filename unknown>:0 
  at Tomboy.Tomboy.StartTrayIcon () [0x00000] in <filename unknown>:0 
  at Tomboy.Tomboy.Main (System.String[] args) [0x00000] in <filename unknown>:0 
[ERROR] FATAL UNHANDLED EXCEPTION: GLib.GException: Failed to contact configuration server; the most common cause is a missing or misconfigured D-Bus session bus daemon. See http://projects.gnome.org/gconf/ for information. (Details -  1: GetIOR failed: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.gnome.GConf was not provided by any .service files)
  at GConf.Client.GetConnections (System.String dir) [0x00000] in <filename unknown>:0 
  at GConf.Client.AddNotify (System.String dir, GConf.NotifyEventHandler notify) [0x00000] in <filename unknown>:0 
  at Tomboy.GConfPreferencesClient.AddNotify (System.String dir, Tomboy.NotifyEventHandler notify) [0x00000] in <filename unknown>:0 
  at Tomboy.Preferences.get_Client () [0x00000] in <filename unknown>:0 
  at Tomboy.Preferences.Get (System.String key) [0x00000] in <filename unknown>:0 
  at Tomboy.TomboyTray.MakeTrayNotesMenu () [0x00000] in <filename unknown>:0 
  at Tomboy.TomboyTray..ctor (Tomboy.NoteManager manager) [0x00000] in <filename unknown>:0 
  at Tomboy.TomboyTray..ctor (Tomboy.NoteManager manager, ITomboyTray tray) [0x00000] in <filename unknown>:0 
  at Tomboy.TomboyTrayIcon..ctor (Tomboy.NoteManager manager) [0x00000] in <filename unknown>:0 
  at Tomboy.Tomboy.StartTrayIcon () [0x00000] in <filename unknown>:0 
  at Tomboy.Tomboy.Main (System.String[] args) [0x00000] in <filename unknown>:0 
```
