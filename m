From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghc-7.4.2-binary hangs and allocates all RAM while trying to find top of build tree
Date: Fri, 10 Feb 2017 14:00:47 +0000
Message-ID: <22628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22628
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I have a nix setup running on a CentOS system with the store on an NFS share in a custom location (/share/nix) without root access.

While installing the latest ghc on my system ghc-7.4.2-binary is pulled in as a dependency.
Compilation hangs on the step below.

    building path(s) ‘/share/nix/store/rlaf2zks0gjj41jk5ag6z7in89pdykwa-ghc-7.4.2-binary’
    unpacking sources
    unpacking source archive /share/nix/store/9asnmvvphrdwrjxscriwaqjsr1pcqiby-ghc-7.4.2-x86_64-unknown-linux.tar.bz2
    source root is ghc-7.4.2
    '/share/nix/store/rlaf2zks0gjj41jk5ag6z7in89pdykwa-ghc-7.4.2-binary/lib/libncursesw.so.5' -> '/share/nix/store/kpir72i2nmqs04bsjx968zgv1k86yir9-ncurses-5.9/lib/libncurses.so'
    not an ELF executable
    not an ELF executable
    cannot find section .interp
    ... (5 repeated)
    cannot find section .interp
    missing ELF header
    cannot find section .interp
    ... (27 repeated)
    cannot find section .interp
    not an ELF executable
    file ./ghc-7.4.2/ghc/stage2/build/tmp/ghc-stage2 had a PT_GNU_STACK program header, converted
    setting SOURCE_DATE_EPOCH to timestamp 1486732808 of file ghc-7.4.2/libraries/unix/dist-install/setup-config
    warning: file ghc-7.4.2/libraries/unix/dist-install/setup-config may be generated; SOURCE_DATE_EPOCH may be non-deterministic
    patching sources
    configuring
    checking for path to top of build tree...

Checking the process list I see:

    37660 99.8  5.7 15210876 15192824 ?   R    14:20  35:57    utils/ghc-pwd/dist-install/build/tmp/ghc-pwd

This process runs until it exhausts all memory and eventually crashes.

This is 100% reproducible with the stable channel. I cannot reproduce it with the unstable channel where installation of ghc completed successfully.
Additionally, if I run this binary manually (shell on the temporary directory), the command finishes successfully and outputs a path almost immediately.

### Steps to reproduce

This hangs:
    nix-repl
    nix-repl> :l <nixos>
    nix-repl> :b ghc

This works:
    nix-repl
    nix-repl> :l <nixunstable>
    nix-repl> :b ghc

## Technical details

    System: CentOS 6.5
    Nix version: nix-env (Nix) 1.11.6
    Nixpkgs version: nixos 16.09.1650.d2cd8a0 and nixunstable 17.03pre100557.3e7dffd

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22628
