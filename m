From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enlightenment 18 - error with cpufreq module
Date: Thu, 24 Jul 2014 15:00:47 +0000
Message-ID: <3360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3360
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When starting the enlightenment version 18 desktop manager on my unstable nixos system, I am getting the following errors regarding the `cpufreq` module:

```
Enlightenment Cpufreq Module:
There was an error trying to set the cpu power state setting via the module's setfreq utility.
```

and

```
Cpufreq Permissions Error:
The freqset binatry in the cpufreq module is not owned by root or does not have the setuid bit set. Please ensure this is the case. For example:

sudo chmod u+s,a+x /nix/store/dbwa7pdwc0wzng07kccmmghsasw7jkqf-enlightenment-0.18.8/lib/enlightenment/modules/cpufreq/linux-gnu-x86_64-ver-00/freqset.
```

It seems `freqset` should be a setuid program in the `e18` configuration.

/cc @matejc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3360
