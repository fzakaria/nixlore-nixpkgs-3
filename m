From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start 100 nixos-containers
Date: Wed, 31 Jul 2019 10:39:48 +0000
Message-ID: <65001.c516795806@nixpkgs.nixlore.dev>
In-Reply-To: <65001@nixpkgs.nixlore.dev>
References: <65001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65001#issuecomment-516795806
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if setting `StartupCPUWeight` on the units will help. This will give the units less cpu shares during boot, which might make the load go down a bit... From `man systemd.resource-control`

```

       CPUWeight=weight, StartupCPUWeight=weight
           Assign the specified CPU time weight to the processes executed, if the unified control group hierarchy is used on the system.
           These options take an integer value and control the "cpu.weight" control group attribute. The allowed range is 1 to 10000.
           Defaults to 100. For details about this control group attribute, see cgroup-v2.txt[2] and sched-design-CFS.txt[4]. The
           available CPU time is split up among all units within one slice relative to their CPU time weight.

           While StartupCPUWeight= only applies to the startup phase of the system, CPUWeight= applies to normal runtime of the system,
           and if the former is not set also to the startup phase. Using StartupCPUWeight= allows prioritizing specific services at
           boot-up differently than during normal runtime.

           Implies "CPUAccounting=true".

           These settings replace CPUShares= and StartupCPUShares=.


```
