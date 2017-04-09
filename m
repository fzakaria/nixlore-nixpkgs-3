From: "janchochol" <janchochol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: booting nixos 17.03 image on i686 laptop MSI wind u100 causes segmentation fault in activate
Date: Sun, 09 Apr 2017 06:53:22 +0000
Message-ID: <23177.c292768144@nixpkgs.nixlore.dev>
In-Reply-To: <23177@nixpkgs.nixlore.dev>
References: <23177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23177#issuecomment-292768144
X-GitHub-Login: janchochol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have probably same issue - booting 17.03 (``nixos-minimal-17.03.914.a00c4aea5f-i686-linux.iso``) leads to similar error.
Update have similar error:
```
[root@router:~]#  nixos-rebuild switch 
building Nix...
building the system configuration...
Invalid \0 character in pathname for require: utf8.pm\0 at /tmp/nixos-rebuild.btuKxy/nix/bin/nix-build line 3.
Can't locate utf8.pm:   No such file or directory at /tmp/nixos-rebuild.btuKxy/nix/bin/nix-build line 3.
BEGIN failed--compilation aborted at /tmp/nixos-rebuild.btuKxy/nix/bin/nix-build line 3.
```

From some experiments, my guess is somehow miscomplied Perl for given processor.
My CPU:
```
[root@router:~]# cat /proc/cpuinfo 
processor	: 0
vendor_id	: GenuineIntel
cpu family	: 6
model		: 28
model name	: Genuine Intel(R) CPU N270   @ 1.60GHz
stepping	: 2
microcode	: 0x204
cpu MHz		: 800.000
cache size	: 512 KB
physical id	: 0
siblings	: 1
core id		: 0
cpu cores	: 1
apicid		: 0
initial apicid	: 0
fdiv_bug	: no
f00f_bug	: no
coma_bug	: no
fpu		: yes
fpu_exception	: yes
cpuid level	: 10
wp		: yes
flags		: fpu vme de tsc msr pae mce cx8 apic sep mtrr pge mca cmov pat clflush dts acpi mmx fxsr sse sse2 ss ht tm pbe nx constant_tsc arch_perfmon pebs bts aperfmperf pni dtes64 monitor ds_cpl est tm2 ssse3 xtpr pdcm movbe lahf_lm dtherm
bugs		:
bogomips	: 3192.01
clflush size	: 64
cache_alignment	: 64
address sizes	: 32 bits physical, 32 bits virtual
power management:
```
