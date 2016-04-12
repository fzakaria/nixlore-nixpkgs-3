From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm does not follow the xserver keymap attributes
Date: Tue, 12 Apr 2016 07:57:35 +0000
Message-ID: <14318.c208766089@nixpkgs.nixlore.dev>
In-Reply-To: <14318@nixpkgs.nixlore.dev>
References: <14318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14318#issuecomment-208766089
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I may have found something.

```
$ systemctl status display-manager.service
● display-manager.service - X11 Server
   [...]
 Main PID: 748 (gdm)
   CGroup: /system.slice/display-manager.service
           ├─748 /nix/store/5wdv9jy03jibradd3bb678qhm0cp4l9a-gdm-3.14.2/bin/gdm
```

When looking at the path above, there is an `etc/gdm/Xsession` file with this content:

```
$ cat /nix/store/5wdv9jy03jibradd3bb678qhm0cp4l9a-gdm-3.14.2/etc/gdm/Xsession
[...]
sysresources=/etc/X11/Xresources 
sysmodmap=/etc/X11/Xmodmap 
sysxkbmap=/etc/X11/Xkbmap

rh6sysresources=/etc/X11/xinit/Xresources 
rh6sysmodmap=/etc/X11/xinit/Xmodmap 
[...]
if [ -z "$XKB_IN_USE" -a ! -L /etc/X11/X ]; then
    if grep '^exec.*/Xsun' /etc/X11/X > /dev/null 2>&1 && [ -f /etc/X11/XF86Config ]; then
       xkbsymbols=`sed -n -e 's/^[     ]*XkbSymbols[   ]*"\(.*\)".*$/\1/p' /etc/X11/XF86Config`
       if [ -n "$xkbsymbols" ]; then
           setxkbmap -symbols "$xkbsymbols"
           XKB_IN_USE=yes
       fi
    fi
fi
[...]
```

all these references to `/etc/X11` are broken. Does it make sense to try to fix those?
