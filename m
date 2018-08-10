From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrk: Segmentation fault
Date: Fri, 10 Aug 2018 00:05:31 +0000
Message-ID: <44827.c411935402@nixpkgs.nixlore.dev>
In-Reply-To: <44827@nixpkgs.nixlore.dev>
References: <44827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44827#issuecomment-411935402
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cannot reproduce:
```bash
$ wrk -c 100 -d 30s -t 4 https://codeberg.org
Running 30s test @ https://codeberg.org
  4 threads and 100 connections
  Thread Stats   Avg      Stdev     Max   +/- Stdev
    Latency   464.99ms  155.40ms   1.01s    64.78%
    Req/Sec    23.04     13.26    80.00     75.27%
  2498 requests in 30.01s, 24.99MB read
  Socket errors: connect 0, read 0, write 0, timeout 5
Requests/sec:     83.24
Transfer/sec:    852.67KB
```

Using latest master version, `lscpu`:
```
Architecture:        x86_64
CPU op-mode(s):      32-bit, 64-bit
Byte Order:          Little Endian
CPU(s):              8
On-line CPU(s) list: 0-7
Thread(s) per core:  2
Core(s) per socket:  4
Socket(s):           1
NUMA node(s):        1
Vendor ID:           GenuineIntel
CPU family:          6
Model:               60
Model name:          Intel(R) Core(TM) i7-4790K CPU @ 4.00GHz
Stepping:            3
CPU MHz:             1779.230
CPU max MHz:         4600.0000
CPU min MHz:         800.0000
BogoMIPS:            8000.30
Virtualization:      VT-x
L1d cache:           32K
L1i cache:           32K
L2 cache:            256K
L3 cache:            8192K
NUMA node0 CPU(s):   0-7
Flags:               fpu vme de pse tsc msr pae mce cx8 apic sep mtrr pge mca cmov pat pse36 clflush dts acpi mmx fxsr sse sse2 ss ht tm pbe syscall nx pdpe1gb rdtscp lm constant_tsc arch_perfmon pebs bts rep_good nopl xtopology nonstop_tsc cpuid aperfmperf pni pclmulqdq dtes64 monitor ds_cpl vmx est tm2 ssse3 sdbg fma cx16 xtpr pdcm pcid sse4_1 sse4_2 x2apic movbe popcnt aes xsave avx f16c rdrand lahf_lm abm cpuid_fault epb invpcid_single pti tpr_shadow vnmi flexpriority ept vpid fsgsbase tsc_adjust bmi1 hle avx2 smep bmi2 erms invpcid rtm xsaveopt dtherm ida arat pln pts
```

`Linux paul 4.14.54 #1-NixOS SMP Sun Jul 8 13:30:53 UTC 2018 x86_64 GNU/Linux`

Maybe post `lscpu` as well? Also, an strace of the command might be helpful.
