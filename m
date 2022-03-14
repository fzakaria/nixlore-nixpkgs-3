From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS don't use CPUs full potential
Date: Mon, 14 Mar 2022 21:02:59 +0000
Message-ID: <67113.c1067284224@nixpkgs.nixlore.dev>
In-Reply-To: <67113@nixpkgs.nixlore.dev>
References: <67113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67113#issuecomment-1067284224
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when i set `intel_pstate=passive` the issue is gone.

`intel_pstate=no_hwp` and `intel_pstate=disable` are not allowed

```
[root@nixos:~]# echo "disable" >  /sys/devices/system/cpu/intel_pstate/status
-bash: echo: write error: Invalid argument
```

When i suspend and resume the system, the CPU is limited to 3 or 2 GHz. So this is not a solution.
