From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dbus: unable to reload configuration: Failed to open "/etc/dbus-1/system.conf"
Date: Thu, 08 Sep 2016 13:18:32 +0000
Message-ID: <16514.c245594113@nixpkgs.nixlore.dev>
In-Reply-To: <16514@nixpkgs.nixlore.dev>
References: <16514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16514#issuecomment-245594113
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the issue is purely the absense of `/etc/dbus-1/system.conf`, how about instead of generating `/etc/dbus-1/system-local.conf` we just generate `system.conf` directly and then patch `$out/share/dbus-1/system.conf` to `include` that instead?

Edit: Secondly, from the manual:

```
SIGHUP will cause the D-Bus daemon to PARTIALLY reload its configuration file and to flush its 
user/group information caches. Some configuration changes would require kicking all apps off 
the bus; so they will only take effect if you restart the daemon. Policy changes should take 
effect with SIGHUP.
```

The question is if there is a graceful way to restart all the affected services. Maybe we shouldn't restart but only reload?
