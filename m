From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS don't use CPUs full potential
Date: Sun, 06 Sep 2020 17:10:45 +0000
Message-ID: <67113.c687844606@nixpkgs.nixlore.dev>
In-Reply-To: <67113@nixpkgs.nixlore.dev>
References: <67113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67113#issuecomment-687844606
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Does #69048 fix the problem for everyone?

don't look like it's fixed :grimacing: 

```
[davidak@gaming:~/code/nixos-homepage]$ nix run nixpkgs.linuxPackages.cpupower -c sudo cpupower frequency-info
[1 copied (0.2 MiB), 0.1 MiB DL]
[sudo] password for davidak: 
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

---

 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.19, NixOS, 20.03.2868.ff6a070b4ef (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"home-manager-20.03, nixos-20.03.2868.ff6a070b4ef, nixos-hardware, nixos-unstable-20.09pre239318.c59ea8b8a0e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
