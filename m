From: "pedrovelho" <pedrovelho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-language-server: init at 2020-04-24
Date: Sat, 25 Apr 2020 15:33:42 +0000
Message-ID: <85930.c619396999@nixpkgs.nixlore.dev>
In-Reply-To: <85930@nixpkgs.nixlore.dev>
References: <85930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85930#issuecomment-619396999
X-GitHub-Login: pedrovelho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirm the maintainers issue is gone. It does not work on my machine but I am not sure this is a problem only I have. It is strange but I have the same behavior as vscode-with-extensions, it is like the binary is not executable on my architecture.

```bash
$ ls /nix/store/nmrdpcsr4hp2inqm0691ndgw9b6cql9i-python-language-server-2020-04-17/lib/Microsoft.Python.LanguageServer
/nix/store/nmrdpcsr4hp2inqm0691ndgw9b6cql9i-python-language-server-2020-04-17/lib/Microsoft.Python.LanguageServer
$ /nix/store/nmrdpcsr4hp2inqm0691ndgw9b6cql9i-python-language-server-2020-04-17/lib/Microsoft.Python.LanguageServer 
zsh: no such file or directory: /nix/store/nmrdpcsr4hp2inqm0691ndgw9b6cql9i-python-language-server-2020-04-17/lib/Microsoft.Python.LanguageServer
$ /usr/bin/bash /nix/store/nmrdpcsr4hp2inqm0691ndgw9b6cql9i-python-language-server-2020-04-17/lib/Microsoft.Python.LanguageServer
zsh: no such file or directory: /usr/bin/bash
$ /usr/bin/env bash /nix/store/nmrdpcsr4hp2inqm0691ndgw9b6cql9i-python-language-server-2020-04-17/lib/Microsoft.Python.LanguageServer
/nix/store/nmrdpcsr4hp2inqm0691ndgw9b6cql9i-python-language-server-2020-04-17/lib/Microsoft.Python.LanguageServer: /nix/store/nmrdpcsr4hp2inqm0691ndgw9b6cql9i-python-language-server-2020-04-17/lib/Microsoft.Python.LanguageServer: cannot execute binary file
 $ ldd /nix/store/nmrdpcsr4hp2inqm0691ndgw9b6cql9i-python-language-server-2020-04-17/lib/Microsoft.Python.LanguageServer
	linux-vdso.so.1 (0x00007fffaed7e000)
	libpthread.so.0 => /nix/store/6m2k8kx8h216jlx9dg3lp4m90bz05yck-glibc-2.30/lib/libpthread.so.0 (0x00007fc7153d0000)
	libdl.so.2 => /nix/store/6m2k8kx8h216jlx9dg3lp4m90bz05yck-glibc-2.30/lib/libdl.so.2 (0x00007fc7153cb000)
	libstdc++.so.6 => not found
	libm.so.6 => /nix/store/6m2k8kx8h216jlx9dg3lp4m90bz05yck-glibc-2.30/lib/libm.so.6 (0x00007fc71528b000)
	libgcc_s.so.1 => /nix/store/6m2k8kx8h216jlx9dg3lp4m90bz05yck-glibc-2.30/lib/libgcc_s.so.1 (0x00007fc715271000)
	libc.so.6 => /nix/store/6m2k8kx8h216jlx9dg3lp4m90bz05yck-glibc-2.30/lib/libc.so.6 (0x00007fc7150b2000)
	/lib64/ld-linux-x86-64.so.2 => /nix/store/6m2k8kx8h216jlx9dg3lp4m90bz05yck-glibc-2.30/lib64/ld-linux-x86-64.so.2 (0x00007fc7153f3000)
```
I installed it by cloning your fork, checking out your branch, and using the `export NIXPKGS=~/tmpdev/nixpkgs` as described on the [wiki](https://nixos.wiki/wiki/Nixpkgs/Create_and_debug_packages). I finally installed it using `nix-env -f $NIXPKGS -iA python-language-server`. Please let me know if I am not installing it right.

My architecture if it helps.

```bash
> uname -a 
Linux fox 5.4.33 #1-NixOS SMP Fri Apr 17 08:50:26 UTC 2020 x86_64 GNU/Linux
```
