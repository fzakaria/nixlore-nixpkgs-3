From: "janchochol" <janchochol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: booting nixos 17.03 image on i686 laptop MSI wind u100 causes segmentation fault in activate
Date: Mon, 10 Apr 2017 08:16:04 +0000
Message-ID: <23177.c292880314@nixpkgs.nixlore.dev>
In-Reply-To: <23177@nixpkgs.nixlore.dev>
References: <23177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23177#issuecomment-292880314
X-GitHub-Login: janchochol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perl crashes quite randomly:
```
[root@router:~]# nixos-rebuild switch
building Nix...
building the system configuration...
Invalid \0 character in pathname for require: utf8.pm\0 at /tmp/nixos-rebuild.EQtLcC/nix/bin/nix-build line 3.
Can't locate utf8.pm:   No such file or directory at /tmp/nixos-rebuild.EQtLcC/nix/bin/nix-build line 3.
BEGIN failed--compilation aborted at /tmp/nixos-rebuild.EQtLcC/nix/bin/nix-build line 3.

[root@router:~]# nixos-rebuild build
building Nix...
building the system configuration...
"my" variable $f can't be in a package at /nix/store/2d069s0148k1f4nww8jl8yq3m140l95y-perl-5.22.2/lib/perl5/5.22.2/strict.pm line 8, near ", $f"
"my" variable %bitmask can't be in a package at /nix/store/2d069s0148k1f4nww8jl8yq3m140l95y-perl-5.22.2/lib/perl5/5.22.2/strict.pm line 12, near "( %bitmask"
"my" variable $bits can't be in a package at /nix/store/2d069s0148k1f4nww8jl8yq3m140l95y-perl-5.22.2/lib/perl5/5.22.2/strict.pm line 27, near "my $bits "
BEGIN not safe after errors--compilation aborted at /nix/store/2d069s0148k1f4nww8jl8yq3m140l95y-perl-5.22.2/lib/perl5/5.22.2/strict.pm line 38.
Compilation failed in require at /tmp/nixos-rebuild.w69jIm/nix/bin/nix-build line 4.
BEGIN failed--compilation aborted at /tmp/nixos-rebuild.w69jIm/nix/bin/nix-build line 4.
```
Microcode update in Intel latest package for Atom N270:
```
[root@router:~]# dmesg | grep microcode
[    0.000000] microcode: CPU0 microcode updated early to revision 0x218, date = 2009-04-10
[    0.444696] microcode: CPU0 sig=0x106c2, pf=0x4, revision=0x218
[    0.444814] microcode: Microcode Update Driver: v2.01 <tigran@aivazian.fsnet.co.uk>, Peter Oruba
```
Compared to previous version (for my not-updated CPU):
```
[root@router:~]# dmesg | grep microcode
[    0.000000] Atom PSE erratum detected, BIOS microcode update recommended
[    0.014976] Atom PSE erratum detected, BIOS microcode update recommended
[    0.447488] microcode: CPU0 sig=0x106c2, pf=0x4, revision=0x204
[    0.447609] microcode: Microcode Update Driver: v2.01 <tigran@aivazian.fsnet.co.uk>, Peter Oruba
```
Applying microcode update does not help (``nixos-switch`` is still failing).
