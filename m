From: "vitiral" <vitiral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rust: nix-build from carnix is not creating binary
Date: Mon, 26 Feb 2018 00:16:09 +0000
Message-ID: <35593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35593
X-GitHub-Login: vitiral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I'm trying to use `carnix` and the rust build system to build my `novault` binary package. [check out the **nix** branch](https://github.com/vitiral/novault/tree/nix)

### Steps to reproduce
I'm using a [slightly modified workflow](https://github.com/NixOS/nixpkgs/pull/35587) 

```
$ carnix -o hello.nix --src ./. Cargo.lock --standalone
$ nix-build -A novault_0_4_0
...
/nix/store/g1hjjr75c5b727bhy9jxrslw2jj90f62-rust_novault-0.4.0
```

The build succeeds (yay! Even with the openssl dependency!). However, this does not create _any binaries_. This is the result:

```
$ tree /nix/store/g1hjjr75c5b727bhy9jxrslw2jj90f62-rust_novault-0.4.0
/nix/store/g1hjjr75c5b727bhy9jxrslw2jj90f62-rust_novault-0.4.0
└── lib
    └── link

$ cat /nix/store/g1hjjr75c5b727bhy9jxrslw2jj90f62-rust_novault-0.4.0/lib/link                                             
-L native=/nix/store/87salxlcfwa8qzgy4fvsvniv7pgkip4h-rust_backtrace-sys-0.1.12/lib/backtrace-sys.out/.libs                                                                                                       
-L native=/nix/store/dl1hzcnxnbbcpf6zdhan58fghvdg3in8-openssl-1.0.2n/lib
-L native=/nix/store/dvaw7aay3hs71ix1f2iq5j8xc8zk1nx4-rust_file-lock-0.0.17/lib/file-lock.out
-l crypto
-l dl
-l ssl
-l static=backtrace
-l static=lock
```

I feel like I'm missing a basic step of some kind :frowning: 

## Technical details
```
$ nix-shell -p nix-info --run "nix-info -m"                                                                               
 - system: `"x86_64-linux"`                                                                                                                                                                                       
 - host os: `Linux 4.14.20, NixOS, 18.03pre129076.831ef4756e3 (Impala)`                                                                                                                                           
 - multi-user?: `yes`                                                                                                                                                                                             
 - sandbox: `no`                                                                                                                                                                                                  
 - version: `nix-env (Nix) 1.11.16`                                                                                                                                                                               
 - channels(root): `"nixos-18.03pre129076.831ef4756e3"`                                                                                                                                                           
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`                                                                                                                                          
                                                                                                                                                                                                                 
$ carnix --version                                                                                                        
carnix 0.6.6
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35593
