From: "meteficha" <meteficha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hamster-time-tracker doesn't start on current 15.09
Date: Thu, 10 Sep 2015 20:26:06 +0000
Message-ID: <9780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9780
X-GitHub-Login: meteficha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no idea what to do here. I'm new to NixOS so I have no idea when hamster started having trouble.
```
$ hamster 

** (process:3475): WARNING **: Trying to register gtype 'GMountMountFlags' as enum when in fact it is of type 'GFlags'

** (process:3475): WARNING **: Trying to register gtype 'GDriveStartFlags' as enum when in fact it is of type 'GFlags'

** (process:3475): WARNING **: Trying to register gtype 'GSocketMsgFlags' as enum when in fact it is of type 'GFlags'
Traceback (most recent call last):
  File "/nix/store/h6fl65v9gl876py3maxjxba0d5gb0vli-hamster-time-tracker-1.04/bin/.hamster-wrapped", line 31, in <module>
    from hamster import client, reports
  File "/nix/store/h6fl65v9gl876py3maxjxba0d5gb0vli-hamster-time-tracker-1.04/lib/python2.7/site-packages/hamster/reports.py", line 31, in <module>
    from configuration import runtime
  File "/nix/store/h6fl65v9gl876py3maxjxba0d5gb0vli-hamster-time-tracker-1.04/lib/python2.7/site-packages/hamster/configuration.py", line 304, in <module>
    conf = GConfStore()
  File "/nix/store/h6fl65v9gl876py3maxjxba0d5gb0vli-hamster-time-tracker-1.04/lib/python2.7/site-packages/hamster/configuration.py", line 188, in __init__
    self._client.add_dir(self.GCONF_DIR[:-1], gconf.CLIENT_PRELOAD_RECURSIVE)
glib.GError: Falha ao contatar o servidor de configuração; a causa mais comum é a falta ou má configuração do servidor D-Bus. Para mais informações consulte: http://projects.gnome.org/gconf/. (Detalhes -  1: GetIOR falhou: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.gnome.GConf was not provided by any .service files)

$ nixos-version 
15.09.295.f9799e7 (Dingo)
```
@bjornfor

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9780
