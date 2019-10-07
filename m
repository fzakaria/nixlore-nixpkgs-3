From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hibernate acts the same as shut down
Date: Mon, 07 Oct 2019 02:02:35 +0000
Message-ID: <70548.c538815173@nixpkgs.nixlore.dev>
In-Reply-To: <70548@nixpkgs.nixlore.dev>
References: <70548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70548#issuecomment-538815173
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vanceism7 I noticed you said it was with xfce's whisker menu.

Here's the code that does this
* https://github.com/gottcode/xfce4-whiskermenu-plugin/blob/fae01b6e1bb35a6fd631919886cf5386b1d1ec6b/panel-plugin/settings.cpp#L163 (hibernate)
* https://github.com/gottcode/xfce4-whiskermenu-plugin/blob/fae01b6e1bb35a6fd631919886cf5386b1d1ec6b/panel-plugin/settings.cpp#L151

So this interacts with `xfce4-session`
Glancing xfce4-session's code, it appears it should be interacting completely with systemd for this purpose.

What does this command return?
```
dbus-send --system --print-reply --dest="org.freedesktop.login1" /org/freedesktop/login1 org.freedesktop.login1.Manager.CanHibernate
```

And does this hibernate your system?
```
dbus-send --system --print-reply --dest="org.freedesktop.login1" /org/freedesktop/login1 org.freedesktop.login1.Manager.Hibernate boolean:true
```
