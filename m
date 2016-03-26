From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: evolution-ews missing, needed for exchange support
Date: Sat, 26 Mar 2016 03:28:21 +0000
Message-ID: <12847.c201699467@nixpkgs.nixlore.dev>
In-Reply-To: <12847@nixpkgs.nixlore.dev>
References: <12847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12847#issuecomment-201699467
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

comparing an `strace` both inside the FHS environment and outside it is somewhat interesting.  Outside the FHS env.:

```
$ strace evolution 2>&1 | grep -v /nix/store | grep /lib | grep evolution | grep -v /opengl-driver
read(12, "volution-3.18.4/lib/evolution/li"..., 1024) = 1024
```

Inside the FHS env:

```
$ strace evolution 2>&1 | grep -v /nix/store | grep /lib | grep evolution | grep -v /opengl-driver
open("/usr/lib/tls/x86_64/libevolution-shell.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
open("/usr/lib/tls/libevolution-shell.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
open("/usr/lib/x86_64/libevolution-shell.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
open("/usr/lib/libevolution-shell.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
open("/usr/lib32/tls/x86_64/libevolution-shell.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
open("/usr/lib32/tls/libevolution-shell.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
open("/usr/lib32/x86_64/libevolution-shell.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
open("/usr/lib32/libevolution-shell.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
open("/usr/lib/libevolution-util.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
open("/usr/lib32/libevolution-util.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
read(12, "lib/evolution/libgnomecanvas.so\n"..., 1024) = 1024
open("/usr/lib/libevolution-mail.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
open("/usr/lib32/libevolution-mail.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
open("/usr/lib/libevolution-calendar.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
open("/usr/lib32/libevolution-calendar.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
open("/usr/lib/libevolution-mail-composer.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
open("/usr/lib32/libevolution-mail-composer.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
open("/usr/lib/libevolution-mail-formatter.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
open("/usr/lib32/libevolution-mail-formatter.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
open("/usr/lib/libevolution-smime.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
open("/usr/lib32/libevolution-smime.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
open("/usr/lib/libevolution-calendar-importers.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
open("/usr/lib32/libevolution-calendar-importers.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
open("/usr/lib/libevolution-addressbook-importers.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
open("/usr/lib32/libevolution-addressbook-importers.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
open("/usr/lib/libevolution-mail-importers.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
open("/usr/lib32/libevolution-mail-importers.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
```

So it looks like in both cases all of their successful loads come from the `evolution` and `evolution-data-server` nix store paths, nothing from the `evolution-ews` nix store or from any absolute `/lib` or `/usr/lib` paths.  But in the FHS env, there are at least attempts to load from absolute `/lib` paths.
