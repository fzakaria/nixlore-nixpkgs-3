From: "pedrovelho" <pedrovelho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ms-python.python vscode extension fails with "... Couldn't find a valid ICU package ..."
Date: Fri, 24 Apr 2020 11:06:33 +0000
Message-ID: <73810.c618947504@nixpkgs.nixlore.dev>
In-Reply-To: <73810@nixpkgs.nixlore.dev>
References: <73810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73810#issuecomment-618947504
X-GitHub-Login: pedrovelho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I decided to write this the hope that someone with a problem like mine arrive here. I am not sure it is related but I really did not find any similar issue somewhere else. I am experiencing a similar problem, however my extension is installed differently. I am on 20.03. I just added the package vscode-with-extensions, and my python extension is failing. The file `~/.vscode/extensions/ms-python.python-2020.4.74986/languageServer.0.5.45/Microsoft.Python.LanguageServer` exists and permissions are correct. However when trying to run it from my default zsh shell I have:

```sh
> ~/.vscode/extensions/ms-python.python-2020.4.74986/languageServer.0.5.45/Microsoft.Python.LanguageServer
zsh: no such file or directory: /home/pvelho/.vscode/extensions/ms-python.python-2020.4.74986/languageServer.0.5.45/Microsoft.Python.LanguageServer
```

Using bash I get the `cannot execute binary file` as when the ELF is not meant to run on the architecture:

```sh
/usr/bin/env bash ./Microsoft.Python.LanguageServer
./Microsoft.Python.LanguageServer: ./Microsoft.Python.LanguageServer: cannot execute binary file
```

I used `ldd` and discovered a missing library dependency:

```sh
> ldd Microsoft.Python.LanguageServer
	linux-vdso.so.1 (0x00007ffc3dfdc000)
	libpthread.so.0 => /nix/store/6m2k8kx8h216jlx9dg3lp4m90bz05yck-glibc-2.30/lib/libpthread.so.0 (0x00007f4b9b4cd000)
	libdl.so.2 => /nix/store/6m2k8kx8h216jlx9dg3lp4m90bz05yck-glibc-2.30/lib/libdl.so.2 (0x00007f4b9b4c8000)
	libstdc++.so.6 => not found
	libm.so.6 => /nix/store/6m2k8kx8h216jlx9dg3lp4m90bz05yck-glibc-2.30/lib/libm.so.6 (0x00007f4b9b388000)
	libgcc_s.so.1 => /nix/store/6m2k8kx8h216jlx9dg3lp4m90bz05yck-glibc-2.30/lib/libgcc_s.so.1 (0x00007f4b9b36e000)
	libc.so.6 => /nix/store/6m2k8kx8h216jlx9dg3lp4m90bz05yck-glibc-2.30/lib/libc.so.6 (0x00007f4b9b1af000)
	/lib64/ld-linux-x86-64.so.2 => /nix/store/6m2k8kx8h216jlx9dg3lp4m90bz05yck-glibc-2.30/lib64/ld-linux-x86-64.so.2 (0x00007f4b9b4f0000)
```

Sorry if I post this in the wrong place. Please let me know if this is related or not, and if you have any idea how to fix it i would appreciate.
