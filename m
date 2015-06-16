From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm/gnome3 insists on starting an ssh-agent
Date: Tue, 16 Jun 2015 11:04:17 +0000
Message-ID: <8351.c112386083@nixpkgs.nixlore.dev>
In-Reply-To: <8351@nixpkgs.nixlore.dev>
References: <8351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8351#issuecomment-112386083
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabled `services.xserver.displayManager.desktopManagerHandlesLidAndPower`, now it seems to start as child of the xsession:

```
1/etc/X11/xkb -nolisten tcp -auth /var/run/gdm/auth-for-gdm-9v6aJx/database -seat seat0 -nolisten tcp
 5184  5251  5184  5184 ?           -1 Sl       0   0:00  \_ gdm-session-worker [pam/gdm-password]
 5251  5261  5261  5261 ?           -1 Ss    1001   0:00      \_ /bin/sh /nix/store/kn6z7z85dvdgvr8msynkaq
b239bylqz8-xsession gnome3
 5261  5278  5278  5278 ?           -1 Ss    1001   0:00          \_ /run/current-system/sw/bin/ssh-agent -- /nix/store/kn6z7z85dvdgvr8msynkaqb239bylqz8-xsession gnome3
```
