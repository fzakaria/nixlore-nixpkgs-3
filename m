From: "reckbo" <reckbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Prefixed nix install: can't find glibc
Date: Thu, 07 Jul 2016 05:14:43 +0000
Message-ID: <16769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16769
X-GitHub-Login: reckbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Following the instructions at https://nixos.org/wiki/How_to_install_nix_in_home_(on_another_distribution), I bootstrapped a nix installation.  However, now when I run `nix-env` under the nix store, I get the errors below
(Note I downloaded and compiled nix 1.11.2 and installed it via nix-env, but when that didn't work I also installed and tried nix-1.12pre ).  Shouldn't the new nix be self contained under the nix-store?
glib-2.23 is installed there.

```
nix-env: /lib64/libc.so.6: version `GLIBC_2.14' not found (required by nix-env)
nix-env: /source/gcc/4.9.2//lib64/libstdc++.so.6: version `GLIBCXX_3.4.21' not found (required by nix-env)
nix-env: /lib64/libc.so.6: version `GLIBC_2.14' not found (required by /data/pnl/soft/nix/store/i8ka115v5hvyav7c72yjjvjv8pw39djg-nix-1.12pre4523_3b81b26/lib/libnixexpr.so)
nix-env: /source/gcc/4.9.2//lib64/libstdc++.so.6: version `GLIBCXX_3.4.21' not found (required by /data/pnl/soft/nix/store/i8ka115v5hvyav7c72yjjvjv8pw39djg-nix-1.12pre4523_3b81b26/lib/libnixexpr.so)
nix-env: /lib64/libc.so.6: version `GLIBC_2.14' not found (required by /data/pnl/soft/nix/store/vhvaab4kmd5wzz1lpgk4lbrihf7fiakw-boehm-gc-7.2f/lib/libgc.so.1)
nix-env: /lib64/libc.so.6: version `GLIBC_2.14' not found (required by /data/pnl/soft/nix/store/i8ka115v5hvyav7c72yjjvjv8pw39djg-nix-1.12pre4523_3b81b26/lib/libnixmain.so)
nix-env: /source/gcc/4.9.2//lib64/libstdc++.so.6: version `GLIBCXX_3.4.21' not found (required by /data/pnl/soft/nix/store/i8ka115v5hvyav7c72yjjvjv8pw39djg-nix-1.12pre4523_3b81b26/lib/libnixmain.so)
nix-env: /lib64/libc.so.6: version `GLIBC_2.14' not found (required by /data/pnl/soft/nix/store/i8ka115v5hvyav7c72yjjvjv8pw39djg-nix-1.12pre4523_3b81b26/lib/libnixstore.so)
nix-env: /source/gcc/4.9.2//lib64/libstdc++.so.6: version `GLIBCXX_3.4.21' not found (required by /data/pnl/soft/nix/store/i8ka115v5hvyav7c72yjjvjv8pw39djg-nix-1.12pre4523_3b81b26/lib/libnixstore.so)
nix-env: /lib64/libc.so.6: version `GLIBC_2.14' not found (required by /data/pnl/soft/nix/store/i8ka115v5hvyav7c72yjjvjv8pw39djg-nix-1.12pre4523_3b81b26/lib/libnixutil.so)
nix-env: /source/gcc/4.9.2//lib64/libstdc++.so.6: version `GLIBCXX_3.4.21' not found (required by /data/pnl/soft/nix/store/i8ka115v5hvyav7c72yjjvjv8pw39djg-nix-1.12pre4523_3b81b26/lib/libnixutil.so)
nix-env: /lib64/libc.so.6: version `GLIBC_2.14' not found (required by /data/pnl/soft/nix/store/i8ka115v5hvyav7c72yjjvjv8pw39djg-nix-1.12pre4523_3b81b26/lib/libnixformat.so)
nix-env: /source/gcc/4.9.2//lib64/libstdc++.so.6: version `GLIBCXX_3.4.21' not found (required by /data/pnl/soft/nix/store/i8ka115v5hvyav7c72yjjvjv8pw39djg-nix-1.12pre4523_3b81b26/lib/libnixformat.so)
nix-env: /lib64/libc.so.6: version `GLIBC_2.14' not found (required by /data/pnl/soft/nix/store/cj50l9i33p427myw791m304r22ysd0sb-openssl-1.0.2h/lib/libcrypto.so.1.0.0)
nix-env: /lib64/libc.so.6: version `GLIBC_2.14' not found (required by /data/pnl/soft/nix/store/lh5gin2y58b0z1d68jrr1l477wrwdwgl-libsodium-1.0.10/lib/libsodium.so.18)
nix-env: /lib64/libc.so.6: version `GLIBC_2.14' not found (required by /data/pnl/soft/nix/store/wjdl2b28g5rz1bkx80379q0kb0wyq648-xz-5.2.2/lib/liblzma.so.5)
nix-env: /lib64/libc.so.6: version `GLIBC_2.17' not found (required by /data/pnl/soft/nix/store/wjdl2b28g5rz1bkx80379q0kb0wyq648-xz-5.2.2/lib/liblzma.so.5)
```
### Steps to reproduce

Follow directions at
https://nixos.org/wiki/How_to_install_nix_in_home_(on_another_distribution) to bootstrap 
nix 1.11.2 with gcc 4.9.2 and its libs, and then run newly installed `nix-env` after logging back
into the shell, using the full path to nix-env in the store.
## Technical details
- System: Red Hat Enterprise Linux Server release 6.5,  x86_64 GNU/Linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16769
