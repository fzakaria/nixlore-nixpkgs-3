From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: system units picked up from user path and user units picked up from system path
Date: Fri, 03 May 2019 14:58:59 +0000
Message-ID: <59473.c489125270@nixpkgs.nixlore.dev>
In-Reply-To: <59473@nixpkgs.nixlore.dev>
References: <59473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59473#issuecomment-489125270
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`systemd.pc.in` will result in `${pkgs.systemd.dev}/share/pkgconfig/systemd.pc`, which will be added to `PKG_CONFIG_PATH` by `pkgs/development/tools/misc/pkg-config/setup-hook.sh`, so available in other build processes that query pkgconfig for these paths:

```
$ pkg-config --variable systemduserunitpath systemd 
/etc/systemd/user:/etc/systemd/user:/etc/systemd-mutable/user:/nix/var/nix/profiles/default/lib/systemd/system:/run/systemd/user:/nix/store/5wfca03x78xsxpnf0hcsyqln852pibm2-systemd-239.20190219/lib/systemd/user

$ pkg-config --print-variables systemd 
binfmtdir
catalogdir
containeruidbasemax
containeruidbasemin
dynamicuidmax
dynamicuidmin
modulesloaddir
pcfiledir
prefix
sysctldir
systemdshutdowndir
systemdsleepdir
systemdsystemconfdir
systemdsystemgeneratordir
systemdsystempresetdir
systemdsystemunitdir
systemdsystemunitpath
systemduserconfdir
systemdusergeneratordir
systemduserpresetdir
systemduserunitdir
systemduserunitpath
systemdutildir
systemgidmax
systemuidmax
sysusersdir
tmpfilesdir
```
