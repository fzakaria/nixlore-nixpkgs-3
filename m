From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polari: unbreak
Date: Wed, 12 Jul 2017 14:07:14 +0000
Message-ID: <27320.c314780191@nixpkgs.nixlore.dev>
In-Reply-To: <27320@nixpkgs.nixlore.dev>
References: <27320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27320#issuecomment-314780191
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After reloading dbus using `systemctl --user reload dbus`, Polari can be run using app launcher and idle starts. Unfortunately, it crashes immediately, possibly related to #26113.

```
Jul 12 16:01:23 kaiser dbus-daemon[1124]: Activating service name='org.freedesktop.Telepathy.ConnectionManager.idle'
Jul 12 16:01:23 kaiser dbus-daemon[1124]: Successfully activated service 'org.freedesktop.Telepathy.ConnectionManager.idle'
Jul 12 16:01:24 kaiser telepathy-idle[10329]: No GSettings schemas are installed on the system
Jul 12 16:01:24 kaiser kernel: traps: pool[10331] trap int3 ip:7f18a46c5941 sp:7f18a27ceed0 error:0
Jul 12 16:01:24 kaiser kernel:  in libglib-2.0.so.0.5200.1[7f18a4676000+111000]
```
