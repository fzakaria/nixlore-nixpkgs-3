From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services/printing/cupsd.nix is broken: fails to wire in (correctly installed) ghostscript
Date: Mon, 23 Jan 2017 16:08:00 +0000
Message-ID: <22062.c274530591@nixpkgs.nixlore.dev>
In-Reply-To: <22062@nixpkgs.nixlore.dev>
References: <22062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22062#issuecomment-274530591
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Analysis of `nixos/modules/services/printing/cupsd.nix` reveals that:
1. ghostscript is actually installed and put into `bindir`
```
deepfire@andromedae:~$ grep ServerBin /etc/cups/cups-files.conf
ServerBin /nix/store/93wbhp1pz4x7pfli3rnkijnyagdpdccg-cups-progs/lib/cups
deepfire@andromedae:~$ ls -l /nix/store/93wbhp1pz4x7pfli3rnkijnyagdpdccg-cups-progs/bin/gs
lrwxrwxrwx 1 root root 67 Jan  1  1970 /nix/store/93wbhp1pz4x7pfli3rnkijnyagdpdccg-cups-progs/bin/gs -> /nix/store/n8gbcd55acmhzl1yg12na0ag0rzv68xv-ghostscript-9.20/bin/gs
```
2. the constructed `PATH` (as seen in `envp[22]` above) is wrong:
```
deepfire@andromedae:~$ ls /nix/store/wbmc1rslpm6dvja8nihhw3khkc5yrci3-cups-progs/bin
ls: cannot access '/nix/store/wbmc1rslpm6dvja8nihhw3khkc5yrci3-cups-progs/bin': No such file or directory
```
