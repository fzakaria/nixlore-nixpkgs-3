From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minecraft: 2.1.13509 -> 2.1.14947
Date: Wed, 20 May 2020 21:40:15 +0000
Message-ID: <88218.c631741871@nixpkgs.nixlore.dev>
In-Reply-To: <88218@nixpkgs.nixlore.dev>
References: <88218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88218#issuecomment-631741871
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't run, seems to fail to find libuuid:
```bash
$ result/bin/minecraft-launcher
$ strace -e trace=file result/bin/minecraft-launcher
[...]
openat(AT_FDCWD, "/nix/store/m7chc42b0mjndgmy5jsd4l2kgfhqpp67-libX11-1.6.8/lib/libuuid.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/nwsn18fysga1n5s0bj4jp4wfwvlbx8b1-glibc-2.30/lib/libuuid.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
+++ exited with 255 +++
```
