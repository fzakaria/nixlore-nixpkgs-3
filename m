From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polari: unbreak
Date: Wed, 12 Jul 2017 13:40:51 +0000
Message-ID: <27320.c314772289@nixpkgs.nixlore.dev>
In-Reply-To: <27320@nixpkgs.nixlore.dev>
References: <27320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27320#issuecomment-314772289
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Travis build failed due to no space left on device from a rebuild of gapps.

---

As for the connection problem, journal contains the following:

```
request_connection_cb: RequestConnection failed: The name org.freedesktop.Telepathy.ConnectionManager.idle was not provided by any .service files
```

It looks like both the problems are caused by a dbus services not recognized, even though they are installed.

```
$ ls /run/current-system/sw/share/dbus-1/services/ | grep 'Telepathy\|Polari'
org.freedesktop.Telepathy.AccountManager.service
org.freedesktop.Telepathy.Client.Polari.service
org.freedesktop.Telepathy.Client.Vino.service
org.freedesktop.Telepathy.ConnectionManager.idle.service
org.freedesktop.Telepathy.MissionControl5.service
org.gnome.Polari.service
```
