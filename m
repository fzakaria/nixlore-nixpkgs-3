From: "srid" <srid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GPG: No pinentry
Date: Fri, 27 Nov 2020 17:29:26 +0000
Message-ID: <35464.c734931034@nixpkgs.nixlore.dev>
In-Reply-To: <35464@nixpkgs.nixlore.dev>
References: <35464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35464#issuecomment-734931034
X-GitHub-Login: srid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it is trying to locate the sockets in wrong location:

```
stat("/run/user/1000/gnupg/S.gpg-agent", 0x7fffa0c079d0) = -1 ENOENT (No such file or directory)
stat("/run/user/1000/gnupg/S.gpg-agent", 0x7fffa0c079d0) = -1 ENOENT (No such file or directory)
connect(3, {sa_family=AF_UNIX, sun_path="/run/user/1000/gnupg/S.gpg-agent"}, 34) = -1 ENOENT (No such file or directory)
stat("/run/user/1000/gnupg/S.gpg-agent", 0x7fffa0c079d0) = -1 ENOENT (No such file or directory)
stat("/run/user/1000/gnupg/S.gpg-agent", 0x7fffa0c079d0) = -1 ENOENT (No such file or directory)
connect(3, {sa_family=AF_UNIX, sun_path="/run/user/1000/gnupg/S.gpg-agent"}, 34) = -1 ENOENT (No such file or directory)
stat("/run/user/1000/gnupg/S.gpg-agent", {st_mode=S_IFSOCK|0700, st_size=0, ...}) = 0
stat("/run/user/1000/gnupg/S.gpg-agent", {st_mode=S_IFSOCK|0700, st_size=0, ...}) = 0
connect(3, {sa_family=AF_UNIX, sun_path="/run/user/1000/gnupg/S.gpg-agent"}, 34) = 0
```

The `gpg-agent` launched by systemd does not create any socket under `/run/user/1000/gnupg/`. That is *very strange*, because its logs do indicate that:

```
Nov 27 12:28:00 bebe gpg-agent[18372]: using fd 3 for std socket (/run/user/1000/gnupg/S.gpg-agent)
```
