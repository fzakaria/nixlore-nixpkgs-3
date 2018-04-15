From: "enolan" <enolan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice constant high cpu usage.
Date: Sun, 15 Apr 2018 02:29:14 +0000
Message-ID: <37703.c381375411@nixpkgs.nixlore.dev>
In-Reply-To: <37703@nixpkgs.nixlore.dev>
References: <37703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37703#issuecomment-381375411
X-GitHub-Login: enolan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wrapper script seems to have broken something else. When I start `soffice` I get the following output:
```
mkdir: cannot create directory ‘/run/user/1000/libreoffice-dbus’: File exists
dbus[16856]: Unknown group "netdev" in message bus configuration file
dbus[16856]: Unknown username "pulse" in message bus configuration file
dbus[16856]: Unknown group "netdev" in message bus configuration file
dbus-daemon[16856]: Failed to drop supplementary groups: Operation not permitted
dbus-daemon[16856]: Failed to start message bus: Failed to set GID to 4: Operation not permitted
I18N: Operating system doesn't support locale ""
I18N: Operating system doesn't support locale "en_US"
```

It starts and is usable, but the theme is wrong.

![libreoffice theming](https://user-images.githubusercontent.com/61517/38774255-56099158-4019-11e8-9011-d5312865e37f.png)

Cropped. The font is wrong, and the menu colors are wrong too.

My `$DBUS_SESSION_BUS_ADDRESS` is set to `unix:abstract=/tmp/dbus-Rc0rWjnibW,guid=e445347ae05104306f7ac08e5ac68e7f` and `$DBUS_SYSTEM_BUS_ADDRESS` is unset. It works normally if I run it directly, without the wrapper.
