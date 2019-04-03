From: "tg-x" <tg-x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: invalid instruction in libmpir
Date: Wed, 03 Apr 2019 23:40:30 +0000
Message-ID: <58950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58950
X-GitHub-Login: tg-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`SIGILL` crash in `mpn_lshift` at `vpbroadcastq %xmm6,%ymm6`
```
Program received signal SIGILL, Illegal instruction.
0x00007ffff7f8c8b5 in mpn_lshift () from /run/current-system/sw/lib/libmpir.so.23
(gdb) bt
#0  0x00007ffff7f8c8b5 in mpn_lshift () from /run/current-system/sw/lib/libmpir.so.23
#1  0x0000000000568019 in ml_z_shift_left ()
#2  0x00000000004840d6 in camlNocrypto__Numeric__lsl_1789 () at src/numeric.ml:94
#3  0x0000000000484688 in camlNocrypto__Numeric__loop_1833 () at src/numeric.ml:124
#4  0x0000000000494a39 in camlNocrypto__Dh__s_group_2386 () at src/dh.ml:81
#5  0x0000000000494ca9 in camlNocrypto__Dh__entry () at src/dh.ml:93
#6  0x00000000004786f9 in caml_program ()
#7  0x000000000058b7ba in caml_start_program ()
#8  0x000000000058bb25 in caml_startup_common (argv=0x7fffffffd6f8, pooling=<optimized out>, pooling@entry=0) at startup.c:157
#9  0x000000000058bb7b in caml_startup_exn (argv=<optimized out>) at startup.c:162
#10 caml_startup (argv=<optimized out>) at startup.c:167
#11 0x000000000058bba2 in caml_main (argv=<optimized out>) at startup.c:174
#12 0x0000000000477f2c in main (argc=<optimized out>, argv=<optimized out>) at main.c:44

0x7ffff7f8c8b5 <mpn_lshift+149> vpbroadcastq %xmm6,%ymm6
```
```
# cat /proc/cpuinfo
model name      : Intel(R) Core(TM) i5-3320M CPU @ 2.60GHz
...
flags           : fpu vme de pse tsc msr pae mce cx8 apic sep mtrr pge mca cmov pat pse36 clflush dts acpi mmx fxsr sse sse2 ss ht tm pbe syscall nx rdtscp lm constant_tsc arch_perfmon pebs bts rep_good nopl xtopology nonstop_tsc cpuid aperfmperf pni pclmulqdq dtes64 monitor ds_cpl vmx smx est tm2 ssse3 cx16 xtpr pdcm pcid sse4_1 sse4_2 x2apic popcnt tsc_deadline_timer aes xsave avx f16c rdrand lahf_lm cpuid_fault epb pti tpr_shadow vnmi flexpriority ept vpid fsgsbase smep erms xsaveopt dtherm ida arat pln pts
```
### Steps to reproduce

run program using libmpir-3.0.0

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.32, NixOS, 19.03beta171931.3a4ffdd38b5 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.03beta171931.3a4ffdd38b5`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
cc @7c6f434c

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58950
