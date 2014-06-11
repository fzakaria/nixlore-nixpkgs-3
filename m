From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: upower -d reporting 0% battery
Date: Wed, 11 Jun 2014 07:33:14 +0000
Message-ID: <2884.c45710582@nixpkgs.nixlore.dev>
In-Reply-To: <2884@nixpkgs.nixlore.dev>
References: <2884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2884#issuecomment-45710582
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oddly enough, this works:

```
$ dbus-send --print-reply             --system             --dest=org.freedesktop.UPower             /org/freedesktop/UPower             org.freedesktop.UPower.EnumerateDevices
method return sender=:1.246 -> dest=:1.255 reply_serial=2
   array [
      object path "/org/freedesktop/UPower/devices/line_power_AC"
      object path "/org/freedesktop/UPower/devices/battery_BAT0"
   ]
```

So something is listening, but the Suspend() method doesn't exist.

```
Error org.freedesktop.DBus.Error.UnknownMethod: Method "Suspend" with signature "" on interface "org.freedesktop.UPower" doesn't exist
```

http://upower.freedesktop.org/docs/UPower.html

:confused:
