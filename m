From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `optipng`: Segmentation Fault in master
Date: Thu, 10 Aug 2017 13:46:34 +0000
Message-ID: <28106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28106
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Optipng crashes with a segmentation fault on current `master` as of c2ef89aac97b6eb8e3efe53173ec8eea7d2ebf17.

`gdb` points to the `cexcept` library used to throw/catch exceptions. https://github.com/gaspardle/OptiPNG.net/blob/master/optipng/src/cexcept/cexcept.h

```
Starting program: /nix/store/alplyfp3sz62qs87rlmwpl6mbk25p27r-optipng-0.7.6/bin/optipng

Program received signal SIGSEGV, Segmentation fault.
0x00007ffff73e2d70 in __longjmp_chk () from /nix/store/2jyv8gb7paxxmc31h47ky8my18bd0b85-glibc-2.25/lib/libc.so.6
(gdb) bt
#0  0x00007ffff73e2d70 in __longjmp_chk () from /nix/store/2jyv8gb7paxxmc31h47ky8my18bd0b85-glibc-2.25/lib/libc.so.6
#1  0x0000000000402560 in opng_check_idat_size.part ()
```
relevant source: https://github.com/gaspardle/OptiPNG.net/blob/5c36a086e128b6e50317aeef5395ae7e95446e12/optipng/src/optipng/optim.c#L403-L408

### Steps to reproduce

`nix-build . -A optipng && result/bin/optipng`

## Bisect

Automatic `git-bisect` points to 093cc00cdd9d8cf31ecce5bc1dd3645c460a1b98 being the first bad revision. However, I don't have enough knowledge of this piece of *nix to understand why it causes optipng to fail in the `longjmp`.

## Technical details

* System: nixos-master
* Nix version: 1.11.11
* Nixpkgs version: c2ef89aac97b6eb8e3efe53173ec8eea7d2ebf17
* Sandboxing enabled: yes

CC @Ericson2314

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28106
