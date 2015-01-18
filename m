From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Enable /etc/rc.local compatibility via systemd
Date: Sun, 18 Jan 2015 11:29:11 +0000
Message-ID: <5819.c70404577@nixpkgs.nixlore.dev>
In-Reply-To: <5819@nixpkgs.nixlore.dev>
References: <5819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5819#issuecomment-70404577
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are plenty of users who don't want to deal with writing either systemd startup scripts or deal with learning how to write nix modules. But they want simple thing as /etc/rc.local to quickly add something they want "autoexec" on start :-)

For example I'm using it currently for:

```
$ cat /etc/rc.local 
#!/bin/sh -e

# On virtual machine guest you don't need any "fair" scheduler. So use "deadline" one.
echo "deadline" > /sys/block/sda/queue/scheduler &

/run/current-system/sw/bin/opendkim -x /etc/opendkim.conf -u opendkim -P /var/run/opendkim/opendkim.pid -l &
##systemctl managed now#dovecot -c /etc/dovecot/dovecot.conf &

exit 0
```

### Reason 1

sysctl is working only with the `/proc/*` parameters, not with the `/sys/*` ones, therefore I see no other way (so far) to set this setting rather than to use simple `/etc/rc.local` config file :-)

### Reason 2

for the opendkim, I haven't had a minute yet to write a service module for it, but I need my email server up & running, therefore `/etc/rc.local` file is only solution for me (and for many other who don't know how to write service modules or don't want).

---

**Upd1**
with this commit, /etc/rc.local won't be automatically available, unless `services.rc-local.enable = true;` is set in the `/etc/nixos/configuration.nix`

**Upd2**
[implemented] Later, the `services.rc-local` can be advanced by making the `/etc/rc.local` file static and its contents to be set based on the `services.rc-local.localCommands` in `configuration.nix`
