From: "dylex" <dylex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnutls-3.6.1 checks fail on CentOS 7
Date: Sun, 17 Dec 2017 17:54:12 +0000
Message-ID: <32767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32767
X-GitHub-Login: dylex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The `p11-kit-trust.sh` test fails because it finds the wrong (system) `p11-kit-trust.so` (it's hard-coded to look in various places but not the right `p11_kit` dependency):

```
located /usr/lib64/pkcs11//p11-kit-trust.so
/dev/shm/gnutls-3.6.1/src/.libs/lt-p11tool: Relink `/mnt/home/sw/nix/store/bn7mlvf2ri8790a9ig5c4pqbvjg07vsr-autogen-5.18.12-lib/lib/libopts.so.25' with `/mnt/home/sw/nix/store/r29bw2xi7gsb59q98blc4pmcl1hw1h58-glibc-2.26-75/lib/libpthread.so.0' for IFUNC symbol `system'
p11-kit: couldn't load module: /usr/lib64/pkcs11//p11-kit-trust.so: libfreebl3.so: cannot open shared object file: No such file or directory
pkcs11_add_provider: PKCS #11 initialization error.
/dev/shm/gnutls-3.6.1/src/.libs/lt-p11tool: Relink `/mnt/home/sw/nix/store/bn7mlvf2ri8790a9ig5c4pqbvjg07vsr-autogen-5.18.12-lib/lib/libopts.so.25' with `/mnt/home/sw/nix/store/r29bw2xi7gsb59q98blc4pmcl1hw1h58-glibc-2.26-75/lib/libpthread.so.0' for IFUNC symbol `system'
p11-kit: couldn't load module: /usr/lib64/pkcs11//p11-kit-trust.so: libfreebl3.so: cannot open shared object file: No such file or directory
pkcs11_add_provider: PKCS #11 initialization error.
Exporting failed (1)
FAIL p11-kit-trust.sh (exit status: 1)
```

### Steps to reproduce

Build gnutls on CentOS7 with `p11-kit-trust` rpm installed.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 3.10.0-693.5.2.el7.x86_64, CentOS Linux, 7 (Core)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.15`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32767
