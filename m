From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libdbus calls the wrong dbus-launch binary (was gnome-keyring-daemon[1898]: couldn't connect to dbus session bus)
Date: Tue, 10 Feb 2015 15:39:01 +0000
Message-ID: <4414.c73720677@nixpkgs.nixlore.dev>
In-Reply-To: <4414@nixpkgs.nixlore.dev>
References: <4414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4414#issuecomment-73720677
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ strings /lib/x86_64-linux-gnu/libdbus-1.so.3.7.6|grep dbus-launch
//bin/dbus-launch
```

Of course... if you install dbus tools then it works, otherwise it doesn't. Don't like this very much honestly.

I think it's better if we make a dbus-and-tools, for derivations requiring that the lib calls dbus-launch, e.g. glib. Effectively there are three cases:
- Only libs
- Only tools
- Require the lib to call tools

I'm also thinking whether it's correct that libdbus is calling dbus-launch in this context. GNOME keyring is started by dbus itself because of auto activation, why should it dbus-launch...
