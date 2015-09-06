From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spacefm: warnings on startup, missing dependencies, thumbnails don't work
Date: Sun, 06 Sep 2015 15:56:47 +0000
Message-ID: <9678.c138095064@nixpkgs.nixlore.dev>
In-Reply-To: <9678@nixpkgs.nixlore.dev>
References: <9678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9678#issuecomment-138095064
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding

```
    hicolor_icon_theme
    gnome3.adwaita-icon-theme
```

as dependencies, fixes the icon warnings. Leaving the only warning on startup as:

```
$ spacefm

** (.spacefm-wrapped:14409): WARNING **: Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files

** (.spacefm-wrapped:14409): WARNING **: No root settings found in /etc/spacefm/  Setting a root editor in Preferences should remove this warning on startup.   Otherwise commands run as root may present a security risk.
```
