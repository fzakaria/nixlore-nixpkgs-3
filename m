From: "CrazedProgrammer" <CrazedProgrammer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Powertop no longer shows cpufreq_stats ( CPU_FREQ_STATS is turned off in kernel )
Date: Sat, 23 Feb 2019 11:23:19 +0000
Message-ID: <56102.c466640178@nixpkgs.nixlore.dev>
In-Reply-To: <56102@nixpkgs.nixlore.dev>
References: <56102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56102#issuecomment-466640178
X-GitHub-Login: CrazedProgrammer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't this be enabled by default in [common-config.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/kernel/common-config.nix)?

EDIT: Tried compiling with CONFIG_CPU_FREQ_STAT=y, which succeeded (checked in /proc/config.gz), but I can't find the cpufreq_stats module anywhere. Powertop still doesn't work because of this.
