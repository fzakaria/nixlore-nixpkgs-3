From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: 4.8.0 -> 4.9.1
Date: Thu, 03 May 2018 19:30:05 +0000
Message-ID: <39876.c386410058@nixpkgs.nixlore.dev>
In-Reply-To: <39876@nixpkgs.nixlore.dev>
References: <39876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39876#issuecomment-386410058
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Removing the postFixup phase did not work for me on NixOS either:

```
$ nix-build --version
nix-build (Nix) 2.0
$ nix-build -A mattermost
/nix/store/6b0jynb0szqj81cxsl8y1ivhswxw3wn9-mattermost-4.9.1-bin
$ file /nix/store/6b0jynb0szqj81cxsl8y1ivhswxw3wn9-mattermost-4.9.1-bin/bin/platform
/nix/store/6b0jynb0szqj81cxsl8y1ivhswxw3wn9-mattermost-4.9.1-bin/bin/platform: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /lib64/ld-linux-x86-64.so.2, not stripped
$ nix-info
system: "x86_64-linux", multi-user?: yes, version: nix-env (Nix) 2.0, channels(root): "", channels(ryantm): "nixos-17.03-17.03.902.536d3cac2e", nixpkgs: /home/ryantm/p/nixpkgs
```
ldd fails to run on the binary with "No such file or directory".

With the postFixup phase:

```
$ nix-build -A mattermost
/nix/store/cjfhbsd9ff814637x66zciawvssdsa6x-mattermost-4.9.1-bin
$ file /nix/store/cjfhbsd9ff814637x66zciawvssdsa6x-mattermost-4.9.1-bin/bin/platform
/nix/store/cjfhbsd9ff814637x66zciawvssdsa6x-mattermost-4.9.1-bin/bin/platform: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/27x7pinqdsl9f3rpbm8bsszd9fhwq266-glibc-2.27/lib/ld-linux-x86-64.so.2, not stripped
$ ldd /nix/store/cjfhbsd9ff814637x66zciawvssdsa6x-mattermost-4.9.1-bin/bin/platform
        linux-vdso.so.1 (0x00007fff189ea000)
        libpthread.so.0 => /nix/store/27x7pinqdsl9f3rpbm8bsszd9fhwq266-glibc-2.27/lib/libpthread.so.0 (0x00007f60a420b000)
        libc.so.6 => /nix/store/27x7pinqdsl9f3rpbm8bsszd9fhwq266-glibc-2.27/lib/libc.so.6 (0x00007f60a3e57000)
        /nix/store/27x7pinqdsl9f3rpbm8bsszd9fhwq266-glibc-2.27/lib/ld-linux-x86-64.so.2 (0x00007f60a442a000)
```
