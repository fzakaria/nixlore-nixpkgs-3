From: "GRBurst" <GRBurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot set default cpu frequency governor
Date: Mon, 08 Jul 2019 19:31:58 +0000
Message-ID: <64368.c509360676@nixpkgs.nixlore.dev>
In-Reply-To: <64368@nixpkgs.nixlore.dev>
References: <64368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64368#issuecomment-509360676
X-GitHub-Login: GRBurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cpupower confirms that my cpu supports "powersave" governor:
```sh
$ cpupower frequency-info
analyzing CPU 0:
  driver: intel_pstate
  CPUs which run at the same hardware frequency: 0
  CPUs which need to have their frequency coordinated by software: 0
  maximum transition latency:  Cannot determine or is not supported.
  hardware limits: 400 MHz - 4.00 GHz
  available cpufreq governors: performance powersave
  current policy: frequency should be within 400 MHz and 4.00 GHz.
                  The governor "performance" may decide which speed to use
                  within this range.
  current CPU frequency: Unable to call hardware
  current CPU frequency: 3.72 GHz (asserted by call to kernel)
  boost state support:
    Supported: yes
    Active: yes
```

Setting in manually with `cpupower` does work.

Therefore I guess it is the cpufreq service and not a configurational thing.
