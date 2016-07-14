From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ova test is holding back unstable release
Date: Thu, 14 Jul 2016 11:39:21 +0000
Message-ID: <16949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16949
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I've tried to `git bisect` and this is the last `git bisect visualize` I could get before my laptop tried to rebuild the world from source:
```
Vladimír Čunát     | 19e80fa  | Mon Jun 27 17:02:19 2016 +0200 | pypy: fix pyexpat tests with expat-2.2.0  (refs/bisect/bad)
Vladimír Čunát     | 36ffb43  | Sat Jun 25 10:24:56 2016 +0200 | Merge #16477: expat: 2.1.1 -> 2.2.0 
Alexander Ried     | 964fd18  | Fri Jun 24 17:54:57 2016 +0200 | expat: 2.1.1 -> 2.2.0 
Vladimír Čunát     | 38bf360  | Thu Jun 23 12:20:32 2016 +0200 | Merge #16360: gnutls: 3.4.11 -> 3.4.13  +  3.5.1 
Vladimír Čunát     | d3e599c  | Thu Jun 23 12:16:40 2016 +0200 | Merge #16355: gcc: darwin support 
Vladimír Čunát     | 73bfbfa  | Thu Jun 23 12:14:09 2016 +0200 | Merge #16385: libmicrohttpd: 0.9.44 -> 0.9.50  (HEAD)
Vladimír Čunát     | 3c89351  | Thu Jun 23 12:12:52 2016 +0200 | Merge #16406: coreutils: use single-binary build 
Vladimír Čunát     | 91c1317  | Thu Jun 23 12:11:21 2016 +0200 | glibc: fixup retaining bootstrap-tools reference 
Vladimír Čunát     | 6b27ceb  | Thu Jun 23 12:07:57 2016 +0200 | Merge 'master' into staging and re-revert merge 
Wout Mertens       | c26bbf0  | Tue Jun 21 21:58:39 2016 +0200 | coreutils: single binary build 
Rahul Gopinath     | 9f159b4  | Tue Jun 21 00:53:26 2016 -0700 | libmicrohttpd: 0.9.44 -> 0.9.50 
Michiel Leenaars   | 2cf31a1  | Mon Jun 20 14:17:13 2016 +0200 | gnutls35: init at 3.5.1 
Michiel Leenaars   | 325dafe  | Mon Jun 20 13:38:33 2016 +0200 | gnutls: 3.4.11 -> 3.4.13 
Gabriel Ebner      | 14c038d  | Mon Jun 20 18:23:39 2016 +0200 | file: 5.25 -> 5.28 
Matthew Bauer      | d5dbeec  | Thu Jun 16 19:42:15 2016 -0500 | json-glib: add libintl for darwin 
Matthew Bauer      | f05bb6d  | Sun Jun 19 23:05:08 2016 -0500 | gcc: fix darwin building 
```
### Steps to reproduce
```
$ nix-build '<nixos/release.nix>' -A ova
[…]
building path(s) ‘/nix/store/0q7ng4s0iypqglmnilr0nqqqv3maabvb-nixos-ova-16.09pre56789.gfedcba-x86_64-linux’
Formatting '/nix/store/0q7ng4s0iypqglmnilr0nqqqv3maabvb-nixos-ova-16.09pre56789.gfedcba-x86_64-linux/nixos.img', fmt=raw size=10737418240
WARNING: Image format was not specified for '/nix/store/0q7ng4s0iypqglmnilr0nqqqv3maabvb-nixos-ova-16.09pre56789.gfedcba-x86_64-linux/nixos.img' and probing guessed raw.
         Automatically detecting the format is dangerous for raw images, write operations on block 0 will be restricted.
         Specify the 'raw' format explicitly to remove the restrictions.
loading kernel modules...
mounting Nix store...
mounting host's temporary directory...
starting stage 2 (/nix/store/4ycjq3iyvnb2i8cfj1nbnx67ngi5y4hc-vm-run-stage2)
[punpacking sources
variable $src or $srcs should point to the source
[q[    1.483845] reboot: Power down
creating VirtualBox disk image...
creating VirtualBox VM...
Virtual machine 'NixOS 16.09pre56789.gfedcba (x86_64-linux)' is created and registered.
UUID: 28e78f75-9e81-40af-9084-9e3ffaafa74a
Settings file: '/tmp/nix-build-nixos-ova-16.09pre56789.gfedcba-x86_64-linux.drv-0/VirtualBox VMs/NixOS 16.09pre56789.gfedcba (x86_64-linux)/NixOS 16.09pre56789.gfedcba (x86_64-linux).vbox'
exporting VirtualBox VM...
0%...10%...20%...30%...40%...50%...60%...70%...80%...90%...100%
Successfully exported 1 machine(s).
builder for ‘/nix/store/8768qihi705cpsvcry2zmbk4cx7rqwi4-nixos-ova-16.09pre56789.gfedcba-x86_64-linux.drv’ failed with exit code 1
error: build of ‘/nix/store/8768qihi705cpsvcry2zmbk4cx7rqwi4-nixos-ova-16.09pre56789.gfedcba-x86_64-linux.drv’ failed
```
cc @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16949
