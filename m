From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DBus is broken on Xfce
Date: Fri, 21 Oct 2016 11:33:45 +0000
Message-ID: <19750.c255358632@nixpkgs.nixlore.dev>
In-Reply-To: <19750@nixpkgs.nixlore.dev>
References: <19750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19750#issuecomment-255358632
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Funny things happen when I try to use `dbus-launch` by myself.

Let's create a new DBus session daemon:

```
$ dbus-launch
DBUS_SESSION_BUS_ADDRESS=unix:abstract=/tmp/dbus-GGeRMqFbPf,guid=d0021bc574263ed05cffbe485809fafd;unix:abstract=/tmp/dbus-cyeuTtqrgQ,guid=9c245041979c97f9d9e9e17b5809fafd
DBUS_SESSION_BUS_PID=9425
```

Okay, is the daemon running?

```
$ ps -A | grep 9425
 9425 ?        00:00:00 dbus-daemon
```

Good, does it listen for something?

```
$ lsof -p 9425
COMMAND    PID   USER   FD      TYPE             DEVICE SIZE/OFF      NODE NAME
...
dbus-daem 9425 abbradar    4u     unix 0x0000000000000000      0t0     61584 @/tmp/dbus-cyeuTtqrgQ type=STREAM
dbus-daem 9425 abbradar    5r  a_inode               0,11        0      7359 inotify
dbus-daem 9425 abbradar    6u     unix 0x0000000000000000      0t0     61585 @/tmp/dbus-GGeRMqFbPf type=STREAM
dbus-daem 9425 abbradar    7u     unix 0x0000000000000000      0t0     55916 type=STREAM
dbus-daem 9425 abbradar    8u     unix 0x0000000000000000      0t0     55917 type=STREAM
```

Oh, nice, it actually does listen on the socket that it advertised. Let's check this out!

```
$ ls /tmp/dbus-GGeRMqFbPf
ls: cannot access '/tmp/dbus-GGeRMqFbPf': No such file or directory
```

...now what? But wait, there's more! There is another socket, at least it should be!...

```
$ ls /tmp/dbus-cyeuTtqrgQ
ls: cannot access '/tmp/dbus-cyeuTtqrgQ': No such file or directory
```

...uh-oh. At this point my faith in everything is shattered.

I did a rollback for now. Any ideas what might this be? I'm not sure what to try next.
