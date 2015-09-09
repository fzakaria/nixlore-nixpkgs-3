From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cpupower needs modprobe
Date: Wed, 09 Sep 2015 11:25:20 +0000
Message-ID: <9611.c138880363@nixpkgs.nixlore.dev>
In-Reply-To: <9611@nixpkgs.nixlore.dev>
References: <9611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9611#issuecomment-138880363
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm yes that seems to be the problem.

The powermanagement module is [setting](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/power-management.nix#L72) the `cpuFreqGovernor` to `ondemand` by default. 

But that is not supported on my system:

```
$ cpupower frequency-info | grep available
  available cpufreq governors: performance, powersave
```

I guess the FIXME in the link I posted relates to this problem.

A workaround for my system would be to set `powerManagement.cpuFreqGovernor` to one of the available governors. However, it would be better if NixOS would choose `powersave` instead of `ondemand` when the system has a modern Intel chip.
