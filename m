From: "Frostman" <Frostman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: 5.4.15 -> 5.5.0
Date: Tue, 28 Jan 2020 18:35:56 +0000
Message-ID: <78704.c579392388@nixpkgs.nixlore.dev>
In-Reply-To: <78704@nixpkgs.nixlore.dev>
References: <78704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78704#issuecomment-579392388
X-GitHub-Login: Frostman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried it using `nixpkgs-review` tool and got 50+ fails. Here are the first couple of errors:

```
builder for '/nix/store/yim933vcac3n32hz8fypq34rz69q5a8v-bpftool-5.5.drv' failed with exit code 2; last 10 log lines:

  Auto-detecting system features:
  ...                        libelf: [ on  ]
  ...                           bpf: [ on  ]

  /nix/store/715fljdrspphbdk255r729zxp4w7lcgk-bash-4.4-p23/bin/bash: /build/linux-5.5/scripts/bpf_helpers_doc.py: /usr/bin/python3
: bad interpreter: No such file or directory
  make[1]: *** [Makefile:185: bpf_helper_defs.h] Error 126
  make[1]: *** Deleting file 'bpf_helper_defs.h'
  make[1]: Leaving directory '/build/linux-5.5/tools/lib/bpf'
  make: *** [Makefile:32: /build/linux-5.5/tools/lib/bpf/libbpf.a] Error 2
builder for '/nix/store/bhjvljc8wrcqx3prrs5lygwzc5hyhs56-perf-linux-5.5.drv' failed with exit code 2; last 10 log lines:
    LD       libsubcmd-in.o
    LD       libperf-in.o
    HOSTLD   pmu-events/jevents-in.o
    AR       libsubcmd.a
    AR       libperf.a
    PERF_VERSION = 5.5.0
    LD       libtraceevent-in.o
    LINK     libtraceevent.a
  make[1]: *** [Makefile.perf:225: sub-make] Error 2
  make: *** [Makefile:70: all] Error 2
```

Just in case, I'm running release-19.09 with the latest kernel. Not sure if it's something with my setup...
