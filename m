From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS don't use CPUs full potential
Date: Wed, 21 Aug 2019 14:42:21 +0000
Message-ID: <67113.c523488466@nixpkgs.nixlore.dev>
In-Reply-To: <67113@nixpkgs.nixlore.dev>
References: <67113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67113#issuecomment-523488466
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mmahut i tested again with `nixos-minimal-19.09pre189585.1412af4b2cf-x86_64-linux.iso`

I have one process running which generates 100% load on one core: `while : ; do : ; done`

```
[nixos@nixos:~]$ nix run nixpkgs.linuxPackages.cpupower -c sudo cpupower frequency-info
analyzing CPU 0:
  driver: intel_pstate
  CPUs which run at the same hardware frequency: 0
  CPUs which need to have their frequency coordinated by software: 0
  maximum transition latency:  Cannot determine or is not supported.
  hardware limits: 800 MHz - 5.00 GHz
  available cpufreq governors: performance powersave
  current policy: frequency should be within 800 MHz and 4.00 GHz.
                  The governor "performance" may decide which speed to use
                  within this range.
  current CPU frequency: Unable to call hardware
  current CPU frequency: 4.00 GHz (asserted by call to kernel)
  boost state support:
    Supported: yes
    Active: yes
```

```
[nixos@nixos:~]$ nix run nixpkgs.linuxPackages.cpupower -c sudo cpupower monitor
    | Nehalem                   || Mperf              || Idle_Stats                                                   
 CPU| C3   | C6   | PC3  | PC6   || C0   | Cx   | Freq  || POLL | C1   | C1E  | C3   | C6   | C7s  | C8   | C9   | C10   
   0|  0.00|  0.78|  0.00|  0.00||  0.06| 99.94|  4000||  0.00|  0.00|  0.00|  0.00|  0.00|  0.00|  0.40|  1.18| 98.39
   8|  0.00|  0.78|  0.00|  0.00||  0.09| 99.91|  3999||  0.00|  0.53|  0.02|  0.00|  0.83|  0.00|  0.79|  0.00| 97.75
   1|  0.01|  0.15|  0.00|  0.00||  0.00|100.00|  3947||  0.00|  0.00|  0.00|  0.00|  0.09|  0.00|  0.00|  0.00| 99.91
   9|  0.01|  0.14|  0.00|  0.00||  0.00|100.00|  3999||  0.00|  0.00|  0.00|  0.00|  0.00|  0.00|  0.00|  0.00|100.00
   2|  0.00|  0.00|  0.00|  0.00|| 99.95|  0.05|  3998||  0.00|  0.00|  0.00|  0.00|  0.00|  0.00|  0.00|  0.00|  0.00
  10|  0.00|  0.00|  0.00|  0.00||  0.00|100.00|  3972||  0.00|  0.00|  0.00|  0.00|  0.00|  0.00|  0.00|  0.00|100.00
   3|  0.01|  0.83|  0.00|  0.00||  0.06| 99.94|  3996||  0.00|  0.00|  0.00|  0.00|  0.08|  0.00|  0.00|  0.00| 99.86
  11|  0.01|  0.81|  0.00|  0.00||  0.02| 99.98|  3954||  0.00|  0.00|  0.00|  0.00|  0.84|  0.00|  0.81|  0.00| 98.34
   4|  0.00|  0.00|  0.00|  0.00||  0.01| 99.99|  3997||  0.00|  0.00|  0.00|  0.00|  0.00|  0.02|  0.00|  0.00| 99.97
  12|  0.00|  0.00|  0.00|  0.00||  0.01| 99.99|  3997||  0.00|  0.00|  0.00|  0.00|  0.00|  0.00|  0.00|  0.00| 99.99
   5|  0.00|  0.42|  0.00|  0.00||  0.06| 99.94|  3999||  0.00|  0.00|  0.00|  0.00|  0.28|  0.00|  0.10|  0.00| 99.57
  13|  0.00|  0.40|  0.00|  0.00||  0.01| 99.99|  3971||  0.00|  0.00|  0.00|  0.00|  0.05|  0.00|  0.00|  0.00| 99.94
   6|  0.06|  0.28|  0.00|  0.00||  0.01| 99.99|  3971||  0.00|  0.00|  0.00|  0.00|  0.27|  0.00|  0.00|  0.00| 99.72
  14|  0.06|  0.27|  0.00|  0.00||  0.00|100.00|  3964||  0.00|  0.00|  0.00|  0.05|  0.10|  0.00|  0.00|  0.00| 99.85
   7|  0.06|  0.09|  0.00|  0.00||  0.00|100.00|  3999||  0.00|  0.00|  0.00|  0.00|  0.00|  0.00|  0.00| 12.84| 87.16
  15|  0.06|  0.08|  0.00|  0.00||  0.00|100.00|  3953||  0.00|  0.00|  0.00|  0.05|  0.00|  0.00|  0.00|  0.00| 99.95
```

@markuskowa thanks for the link, very informative.

even with just one process at 100% load i don't get beyond 4.00 GHz! The one other linux distro i tested (elementary OS, based on Ubuntu) used up to 4,68 with 16 threads at 100%, like windows. so it's a NixOS issue and not a hardware or UEFI settings issue
