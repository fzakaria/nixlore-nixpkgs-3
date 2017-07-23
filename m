From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hamster does not start
Date: Sun, 23 Jul 2017 09:09:55 +0000
Message-ID: <27498.c317239528@nixpkgs.nixlore.dev>
In-Reply-To: <27498@nixpkgs.nixlore.dev>
References: <27498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27498#issuecomment-317239528
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you need to be running Gnome or so?
```
$ hamster 
Traceback (most recent call last):
  File "/nix/store/y3ys0j606xi2kafdd9cpaybkkn14vbvy-hamster-time-tracker-1.04/bin/.hamster-wrapped", line 31, in <module>
    from hamster import client, reports
  File "/nix/store/y3ys0j606xi2kafdd9cpaybkkn14vbvy-hamster-time-tracker-1.04/lib/python2.7/site-packages/hamster/reports.py", line 31, in <module>
    from configuration import runtime
  File "/nix/store/y3ys0j606xi2kafdd9cpaybkkn14vbvy-hamster-time-tracker-1.04/lib/python2.7/site-packages/hamster/configuration.py", line 304, in <module>
    conf = GConfStore()
  File "/nix/store/y3ys0j606xi2kafdd9cpaybkkn14vbvy-hamster-time-tracker-1.04/lib/python2.7/site-packages/hamster/configuration.py", line 188, in __init__
    self._client.add_dir(self.GCONF_DIR[:-1], gconf.CLIENT_PRELOAD_RECURSIVE)
glib.GError: Failed to contact configuration server; the most common cause is a missing or misconfigured D-Bus session bus daemon. See http://projects.gnome.org/gconf/ for information. (Details -  1: GetIOR failed: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.gnome.GConf was not provided by any .service files)
```
Anyway, I checked the wrapper and it does include `pygobject`. Maybe the problem is that it calls itself but accidentally calls the unwrapped executable. That happens more often.
