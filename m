From: "madhukar93" <madhukar93@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Global shortcuts triggering dbus commands are defunct in Plasma
Date: Sat, 20 Jul 2019 18:13:31 +0000
Message-ID: <38219.c513488372@nixpkgs.nixlore.dev>
In-Reply-To: <38219@nixpkgs.nixlore.dev>
References: <38219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38219#issuecomment-513488372
X-GitHub-Login: madhukar93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any workaround here? Having to open the application every time to take screenshots at the moment.

On pressing `print`

dbus-monitor

```
signal time=1563646220.996644 sender=:1.8 -> destination=(null destination) serial=2684 path=/component/khotkeys; interface=org.kde.kglobalaccel.Component; member=globalShortcutPressed
   string "khotkeys"
   string "{0e9b02f6-499a-4339-aa10-474aeb4f10dc}"
   int64 14753311
```
xsession:

```
 D-Bus call: "org.kde.Spectacle" : "/" : "StartAgent" : ()
```

system details:
```
spectacle 19.04.1
nixos-unstable
Linux 4.19.58 #1-NixOS SMP Wed Jul 10 07:53:48 UTC 2019 x86_64 GNU/Linux
```
