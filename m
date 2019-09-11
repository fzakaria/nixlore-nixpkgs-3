From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Weird DBUS_SESSION_BUS_ADDRESS breaks applications that use dbus
Date: Wed, 11 Sep 2019 13:40:46 +0000
Message-ID: <68498.c530385344@nixpkgs.nixlore.dev>
In-Reply-To: <68498@nixpkgs.nixlore.dev>
References: <68498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68498#issuecomment-530385344
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@srhb We've been looking into the same problem 🤣️

In particular, for me at least, this was causing issues in elementary-greeter
* https://github.com/elementary/greeter/issues/318

in there at least I noticed that DBUS_SESSION_BUS_ADDRESS wasn't set in the greeter session.

Found a bug report tied to lightdm
* https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=829557
didn't look at it too extensively.

> But that seems surprising given the normal value, eg. something like unix:abstract=/tmp/dbus-$xxx,guid=$yyy

In on my current machine and with systemd it's
```
unix:path=/run/user/1000/bus,guid=$some_numbers
```

Though reproducing my setup in a vm it's `/tmp/dbus-*`

And there's this going on in lightdm's home
```
[root@nixos:/var/lib/lightdm/.dbus/session-bus]# cat 181cd21ce7ce43dca4596091b8579442-0 
# This file allows processes on the machine with id 181cd21ce7ce43dca4596091b8579442 using 
# display :0 to find the D-Bus session bus with the below address.
# If the DBUS_SESSION_BUS_ADDRESS environment variable is set, it will
# be used rather than this file.
# See "man dbus-launch" for more details.
DBUS_SESSION_BUS_ADDRESS='unix:abstract=/tmp/dbus-zAZSr2eGyi,guid=3871314941a833927bffde935d78f8f8'
DBUS_SESSION_BUS_PID=843
DBUS_SESSION_BUS_WINDOWID=6291457
```

So I'm guessing that file is used because it isn't set?
