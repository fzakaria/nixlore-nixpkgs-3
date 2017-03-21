From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix GTK dependencies in wrappers
Date: Tue, 21 Mar 2017 18:39:00 +0000
Message-ID: <24133.c288178019@nixpkgs.nixlore.dev>
In-Reply-To: <24133@nixpkgs.nixlore.dev>
References: <24133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24133#issuecomment-288178019
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel Strange thing is -- it's not a `kdeWrapper`ed application, it's rather a plain Qt 5 one (`antimicro`, just a random one that I stumbled upon). `makeQtWrapper` doesn't help either, and `strace` shows this:

```
stat("/nix/store/zsz96vx1q78xispygdzj823lm9yni7gv-qtbase-5.7.1/lib/qt5/plugins/platforms/libqxcb.so", {st_mode=S_IFREG|0555, st_size=14696, ...}) = 0
open("/nix/store/izxnyg94352qxa4a4783dzgnpy5cwazj-glibc-2.25/share/locale/locale.alias", O_RDONLY|O_CLOEXEC) = 3
fstat(3, {st_mode=S_IFREG|0444, st_size=2997, ...}) = 0
read(3, "# Locale name alias data base.\n#"..., 4096) = 2997
read(3, "", 4096)                       = 0
close(3)                                = 0
open("/nix/store/izxnyg94352qxa4a4783dzgnpy5cwazj-glibc-2.25/share/locale/en_US.UTF-8/LC_MESSAGES/libc.mo", O_RDONLY) = -1 ENOENT (No such file or directory)
open("/nix/store/izxnyg94352qxa4a4783dzgnpy5cwazj-glibc-2.25/share/locale/en_US.utf8/LC_MESSAGES/libc.mo", O_RDONLY) = -1 ENOENT (No such file or directory)
open("/nix/store/izxnyg94352qxa4a4783dzgnpy5cwazj-glibc-2.25/share/locale/en_US/LC_MESSAGES/libc.mo", O_RDONLY) = -1 ENOENT (No such file or directory)
open("/nix/store/izxnyg94352qxa4a4783dzgnpy5cwazj-glibc-2.25/share/locale/en.UTF-8/LC_MESSAGES/libc.mo", O_RDONLY) = -1 ENOENT (No such file or directory)
open("/nix/store/izxnyg94352qxa4a4783dzgnpy5cwazj-glibc-2.25/share/locale/en.utf8/LC_MESSAGES/libc.mo", O_RDONLY) = -1 ENOENT (No such file or directory)
open("/nix/store/izxnyg94352qxa4a4783dzgnpy5cwazj-glibc-2.25/share/locale/en/LC_MESSAGES/libc.mo", O_RDONLY) = -1 ENOENT (No such file or directory)
open("/dev/tty", O_RDONLY|O_CLOEXEC)    = 3
fcntl(3, F_SETFD, FD_CLOEXEC)           = 0
close(3)                                = 0
write(2, "This application failed to start"..., 218This application failed to start because it could not find or load the Qt platform plugin "xcb"
```

EDIT: maybe it's just broken -- any idea of another plain Qt 5 application?
