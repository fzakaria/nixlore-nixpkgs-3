From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustc with musl target
Date: Mon, 30 Nov 2020 01:58:45 +0000
Message-ID: <71195.c735502663@nixpkgs.nixlore.dev>
In-Reply-To: <71195@nixpkgs.nixlore.dev>
References: <71195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71195#issuecomment-735502663
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to build rustc 1.47 with musl target without any modifications. I tried to build fd and got a result, but it instantly segfaults on start:

```
[pbb@mozarella:~/proj/nixpkgs]$ nix build -f . pkgsStatic.fd
[...]

[pbb@mozarella:~/proj/nixpkgs]$ file result/bin/fd                                                                                                                                                                                                                                                    
result/bin/fd: ELF 64-bit LSB pie executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/vkh9hgiijvxgdp730qw34z9kgwvlq8pk-musl-1.2.0-x86_64-unknown-linux-musl/lib/ld-musl-x86_64.so.1, not stripped

[pbb@mozarella:~/proj/nixpkgs]$ ldd result/bin/fd
statically linked

[pbb@mozarella:~/proj/nixpkgs]$ result/bin/fd
Segmentation fault (core dumped)

[pbb@mozarella:~/proj/nixpkgs]$
```
