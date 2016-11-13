From: "stapelberg" <stapelberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Debug symbols not available despite following manual
Date: Sun, 13 Nov 2016 22:21:26 +0000
Message-ID: <18538.c260217354@nixpkgs.nixlore.dev>
In-Reply-To: <18538@nixpkgs.nixlore.dev>
References: <18538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18538#issuecomment-260217354
X-GitHub-Login: stapelberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added this to my `/etc/nixos/configuration.nix`:
```
  nixpkgs.config.packageOverrides = pkgs: {
    libffi = pkgs.stdenv.lib.overrideDerivation pkgs.libffi (attrs: {
      outputs = attrs.outputs or ["out"] ++ ["debug"];
      buildInputs = attrs.buildInputs ++ [<nixpkgs/pkgs/build-support/setup-hooks/separate-debug-info.sh>];
    });
  };
```
…and ran `nixos-rebuild switch`. After >2 days of compiling, this does not seem to have worked at all:
```
$ gdb /nix/store/a52xqnhkcvi9igda9d8z1fzk44c5kbcs-network-manager-1.4.2/bin/NetworkManager
Reading symbols from /nix/store/a52xqnhkcvi9igda9d8z1fzk44c5kbcs-network-manager-1.4.2/bin/NetworkManager...(no debugging symbols found)...done.
gdb $ b main
Breakpoint 1 at 0x4360a0
gdb $ r
Starting program: /nix/store/a52xqnhkcvi9igda9d8z1fzk44c5kbcs-network-manager-1.4.2/bin/NetworkManager 
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/hwbvmr4imiyi5ziq6v2snynr7zf022b5-glibc-2.24/lib/libthread_db.so.1".

Breakpoint 1, 0x00000000004360a0 in main ()
gdb $ info sharedlibrary 
From                To                  Syms Read   Shared Object Library
[…]
0x00007ffff43b5b00  0x00007ffff43ba3bc  Yes (*)     /nix/store/j6x44pvr10m7pyln1zl4qs9kasxfh8y1-libffi-3.2.1/lib/../lib64/libffi.so.6
[…]
(*): Shared library is missing debugging information.
```
The feedback cycle is infuriatingly long. Before running any further tests, can someone please explain to me how I can get just NetworkManager’s transitive closure compiled with debug symbols, not the whole world?
