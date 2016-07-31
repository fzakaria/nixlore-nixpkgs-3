From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gdb: Needs codesigning to work on darwin, which clashes with immutability
Date: Sun, 31 Jul 2016 17:56:09 +0000
Message-ID: <17406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17406
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The `gdb` debugger cannot be used on darwin.
### Steps to reproduce

When trying to use `gdb` on darwin to debug a program you get the error:

```
Unable to find Mach task port for process-id 81223: (os/kern) failure (0x5).
 (please check gdb is codesigned - see taskgated(8))
```

This normally can be solved by codesigning the binary: 
http://stackoverflow.com/a/32727069/3139711

> This error occurs because OSX implements a pid access policy which requires a digital signature for binaries to access other processes pids. To enable gdb access to other processes, we must first code sign the binary. This signature depends on a particular certificate, which the user must create and register with the system.

Immutability of the store prevents this method from working:

```
codesign -fs gdb-cert $(which gdb)
error: /Library/Developer/CommandLineTools/usr/bin/codesign_allocate: 
can't create output file: /nix/store/xkn2ixgxs8wlh2269zmwdddjzwcs34kh-gdb-7.11.1/bin/gdb.cstemp (Permission denied)
```

I haven't thought about this to much, but I think this could actually get quite tricky to automate. Because if it were easily automated this security concept would be effectively broken.
## Technical details
- System: OS X 10.9.5
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09pre87549.8a1e7cd"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17406
